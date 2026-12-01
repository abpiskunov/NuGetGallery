# Spec: NuGetGallery to .NET 10 (LTS)

Task `tsk_01M8RS92DA7SX0FCZ08J864QQK` (work item `tsk_01M8RS92D9BYPW5D5QJ23MT95V`), scenario `dotnet-version-upgrade`.

## Decision

- Target: **.NET 10 (LTS)**, `net10.0`. Stored work-item answer, key `target-framework`, source: user.
- Scope: every .NET project in this repository. That is 143 `.csproj` files under `src/`, `tests/` and `tools/`. Excluded: `src/Stats.Warehouse/Stats.Warehouse.sqlproj`, an SSDT project with no target framework. The eShopUpgrade repository has its own task.

## Starting point (evidence read in this repository)

- Frameworks: net472 108 (106 declared, plus the two non-SDK web projects that use `TargetFrameworkVersion` v4.7.2), `net472;netstandard2.0` 16, `net472;netstandard2.1` 11, net8.0 2, net6.0 1, net10.0 5. The 5 net10.0 projects include the Aspire AppHost and need verification only.
- Non-SDK projects: `src/NuGetGallery/NuGetGallery.csproj` (ASP.NET MVC/System.Web/OWIN host) and `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj` (classic ASP.NET).
- `global.json` pins SDK `8.0.318` (`rollForward: latestMajor`). Central package management is on in `Directory.Packages.props`. `Directory.Build.targets` imports `build/WebJob.targets` when `WebJobType` is set.
- Prior assessment: `.github/upgrades/scenarios/dotnet-version-upgrade/assessment.md` was synthesised at commit `29a88885`, under an earlier work item. Since then, commit `841573842` has added the following:
  - `<WebJobType>` to 28 job projects (31 projects set it now);
  - `build/WebJob.targets`, which packages *net472* JobRunner jobs as Windows WebJob zips;
  - JobGuard code and tests in `NuGet.Jobs.Common`;
  - `Web.AppService.config` in NuGetGallery;
  - CI changes.
  
  The old document is therefore stale for those projects. Its findings and blocker list are useful input, but they are not proof of coverage at the current commit.
- CI: `.pipelines/NuGetGallery-CI*.yml` and `.github/workflows/nugetgallery-ci.yml` (windows-2025-vs2026) drive `build.ps1` / `test.ps1` and `dotnet build` of the AppHost.

## Open decisions

The upgrade planning Stage's interview or its spikes decide these. This spec does not decide them.

1. Hosting strategy for NuGetGallery and NuGetCDNRedirect on net10.0, for example an ASP.NET Core port with or without `Microsoft.AspNetCore.SystemWebAdapters`.
2. Data access: whether to keep `System.Data.SqlClient` (21 findings) or move to `Microsoft.Data.SqlClient`, and the EF6 / Entity Framework direction.
3. Library policy for the 27 libraries that target net472 plus netstandard2.x: either `net10.0` only, or `net10.0` plus netstandard2.x.
4. WebJob packaging on net10.0: what `build/WebJob.targets` / `run.cmd` launches, and the App Service hosting model.
5. Legacy OWIN/MVC/Autofac packages: what replaces them.

## Acceptance criteria

See the `spec` artifact on the task. The same list is repeated here:

1. **Assessment coverage.** One assessment covers all 143 projects at a commit that is at or after `841573842`, with zero uncovered projects. Its synthesis is committed under `.github/upgrades/scenarios/dotnet-version-upgrade/`. It replaces the stale `assessment.md`, or states explicitly that it supersedes it.
2. **Baseline.** Before any project file changes, a committed markdown baseline records the following for `NuGetGallery.sln`, `NuGet.Jobs.sln`, `NuGet.Server.Common.sln`, `NuGetGallery.FunctionalTests.sln`, `NuGet.Jobs.FunctionalTests.sln` and `NuGetGallery.Aspire.slnx`: the exact restore, build and test commands, the build result and warning count, and the passed, failed and skipped tests per test project.
3. **Target frameworks.** Every one of the 143 `.csproj` files has a `TargetFramework`/`TargetFrameworks` that includes `net10.0`. None names `net4*`, `netcoreapp*` or `net5.0`–`net9.0`. `netstandard2.x` stays only on libraries the recorded library-policy decision lists. No `TargetFrameworkVersion` remains.
4. **SDK-style.** Every `.csproj` is SDK-style (`<Project Sdk=...>`), including `NuGetGallery.csproj` and `NuGetCDNRedirect.csproj`. No project uses `packages.config`.
5. **SDK and pipelines.** `global.json` pins a 10.0.x SDK. `.pipelines/*.yml`, `.github/workflows/*.yml`, `build.ps1`, `build.shared.ps1`, `test.ps1` and any Dockerfiles meet both of these conditions:
   - they install or select a .NET 10 SDK/runtime;
   - they contain no net472/net8.0/net6.0 output paths, SDK pins or runtime pins.
6. **Packages.** For every solution, a clean `dotnet restore` (after deleting `obj/`) completes with no NU1202/NU1203/NU1101 errors. It also reports no NU1701 warning for a net10.0 asset.
7. **Build.** A clean `dotnet build -c Release` of every solution and of the `.slnx` reports 0 errors with the .NET 10 SDK. Any warning code that is new compared with the baseline (CS0618, SYSLIB*, NU*) is either fixed or listed with a justification in the validation document.
8. **Tests.** `dotnet test` of every test project shows that no test that passed in the baseline fails or disappears. Each such difference is listed with its cause and, if accepted, the decision that accepts it.
9. **Hosts run.** On net10.0, the following start up and pass their smoke tests:
   - NuGetGallery serves the home page, package search, a package details page and sign-in, with HTTP 200 or the expected redirect.
   - NuGetCDNRedirect returns its redirect responses.
   - `dotnet build src/NuGetGallery.AppHost/NuGetGallery.AppHost.csproj` succeeds.

   The results are recorded in the validation document.
10. **WebJobs.** For every project with `<WebJobType>`, `msbuild -t:PackageWebJob` (or its documented replacement) produces a zip. That zip contains a `run.cmd` that launches the net10.0 output and still enables JobGuard. The `JobGuardFacts` tests pass. `build/WebJob.targets` no longer describes itself as net472-only.
11. **Decisions recorded.** Every open decision listed above has a committed record of its answer and evidence, and the code matches that answer.
12. **Final inventory.** A committed final validation document lists all 143 projects with their framework before and after. It shows that none remains on an older framework.
