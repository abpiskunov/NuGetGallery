# Spec: Upgrade NuGetGallery to .NET 10 (LTS)

Task `tsk_01M8RW8MXHY69CTMZ7CCTDVVH0` (repository task, work item `tsk_01M8RW8MXFB8WCPEHDAMY10JS3`).

## Decisions carried in

- Target framework: **.NET 10 (LTS)**, `net10.0`. Source: user answer stored under `ask_user` key `target-framework`.
- Scope: all 143 `.csproj` projects under `src/`, `tests/` and `tools/`. No exclusions. `src/Stats.Warehouse/Stats.Warehouse.sqlproj` is an SSDT SQL project, not a .NET target, and is out of scope.
- eShopUpgrade is handled by its own task.

## Starting state (evidence)

- Project graph: 106 `net472`, 16 `net472;netstandard2.0`, 11 `net472;netstandard2.1`, 2 non-SDK `net472` (`TargetFrameworkVersion` v4.7.2), 5 `net10.0`, 2 `net8.0`, 1 `net6.0`.
- Non-SDK projects: `src/NuGetGallery/NuGetGallery.csproj` (ASP.NET MVC on System.Web/OWIN) and `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj` (classic ASP.NET).
- `global.json` pins SDK `8.0.318` (`rollForward: latestMajor`). `Directory.Packages.props` enables central package management. No `Directory.Build.props`.
- Solutions: `NuGetGallery.sln`, `NuGet.Jobs.sln`, `NuGet.Server.Common.sln`, `NuGetGallery.FunctionalTests.sln`, `NuGet.Jobs.FunctionalTests.sln`, `NuGetGallery.Aspire.slnx`.
- CI: `.github/workflows/nugetgallery-ci.yml`, `.pipelines/NuGetGallery-CI.yml`, `.pipelines/NuGetGallery-CI-dnceng.yml`, `.pipelines/Release-trigger.yml`, plus `build.ps1`, `build.shared.ps1`, `test.ps1`.
- A synthesis from an earlier work item exists at `../../assessment.md` (commit `29a88885`, 12 commits behind `main`). Its assessment IDs are not visible to this work item, so it is context only, not coverage. Commits since then added `<WebJobType>` to 20 job projects and `Web.AppService.config` to `NuGetGallery`. The upgrade must keep both.

## Route

1. Assessment node: an assessment Stage with 6 scan Tasks (clusters c01..c06, disjoint project lists, 25/25/25/25/25/18) and one synthesis Task. The synthesis writes the assessment document.
2. Upgrade planning Stage: reads the synthesis and runs one batched interview with a soft checkpoint. Expected open decisions are the NuGetGallery/NuGetCDNRedirect hosting strategy, System.Data.SqlClient vs Microsoft.Data.SqlClient and EF, the policy for multi-targeted libraries (`netstandard2.x`), and legacy OWIN/MVC/Autofac packages. It then plans spikes, dependency-ordered waves and one final validation Stage.
3. Wave Stages deliver code. The final validation Stage proves the result.

## Acceptance criteria

See the `spec` artifact on this task. They are reproduced here verbatim.

1. Coverage: before any code-changing wave starts, a synthesis Task in this task's subtree has a completed assessment record. That record covers all 143 `.csproj` under `src/`, `tests/` and `tools/`, through scan assessments with disjoint project lists. Its document lists uncovered projects as "none".
2. Decisions recorded: the upgrade planning Stage's spec records the answer and evidence for each open decision the synthesis raised. At minimum these are the NuGetGallery/NuGetCDNRedirect hosting strategy, the SqlClient/EF direction and the multi-target library policy.
3. No old framework: across every `.csproj` in `src/`, `tests/` and `tools/`, no `TargetFramework`, `TargetFrameworks` or `TargetFrameworkVersion` value names `net4*`, `v4.*`, `netcoreapp*` or `net5.0`..`net9.0`. Every project includes `net10.0` (optionally with an OS suffix such as `net10.0-windows`). A `netstandard2.x` entry is allowed only where criterion 2 records a decision to keep it. Any other exception must be a user decision recorded under criterion 2 and listed in the final validation report.
4. SDK-style: every `.csproj` has a `Sdk` attribute on its root `<Project>` element. This includes `src/NuGetGallery/NuGetGallery.csproj` and `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj`. No project uses `packages.config`.
5. SDK pin: `global.json` pins a released (non-preview) .NET 10 SDK `10.0.x`. `dotnet --version` run at the repository root resolves to 10.0.x.
6. Packages: `Directory.Packages.props` and any `VersionOverride` resolve to versions with assets compatible with `net10.0`. A clean `dotnet restore` of each solution reports no NU1202/NU1201 errors and no NU1701 warnings for in-scope projects. Packages that were replaced or removed are listed with the reason.
7. Build: on a clean clone with the .NET 10 SDK, `dotnet restore` and `dotnet build -c Release` succeed with 0 errors for `NuGetGallery.sln`, `NuGet.Jobs.sln`, `NuGet.Server.Common.sln`, `NuGetGallery.FunctionalTests.sln`, `NuGet.Jobs.FunctionalTests.sln` and `NuGetGallery.Aspire.slnx`.
8. Baseline: pass/fail/skip counts per test project were recorded before the first code change, and the record is committed under `.github/upgrades/scenarios/dotnet-version-upgrade/`.
9. Tests: the final run of every unit/facts test project under `tests/` on `net10.0` has no test that passed in the baseline and now fails. Functional tests that need a live deployment are listed as not run, with the reason.
10. Smoke: the NuGetGallery web host starts on the .NET 10 runtime and returns HTTP 200 for `/` and for the packages list page against a local or test configuration. At least one JobRunner-based job executable starts on .NET 10 and exits cleanly when run with its usage or help arguments (or the equivalent no-op).
11. Preserved behavior: the `<WebJobType>` metadata on the job projects, the `JobGuard`/WebJob packaging behavior and `Web.AppService.config` (or its documented .NET 10 equivalent) are retained. `tests/NuGetGallery.Core.Facts/Infrastructure/JobCoordination/JobGuardFacts.cs` passes.
12. CI and scripts: `.github/workflows/nugetgallery-ci.yml`, `.pipelines/*.yml`, `build.ps1`, `build.shared.ps1` and `test.ps1` install or select the .NET 10 SDK and contain no pin to an SDK or runtime older than 10.0 and no `net472` build step that is still required.
13. Docs: the `README.md` prerequisites and build steps name the .NET 10 SDK and a Visual Studio version that supports it.
