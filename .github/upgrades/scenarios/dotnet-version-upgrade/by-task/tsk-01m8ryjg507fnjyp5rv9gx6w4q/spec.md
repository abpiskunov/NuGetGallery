# NuGetGallery: upgrade every .NET project to .NET 10 (LTS)

Task: tsk_01M8RYJG507FNJYP5RV9GX6W4Q (repository node for abpiskunov/NuGetGallery).
Work item: tsk_01M8RYJG4Z0J3CJ37RMPD6PP4J. The eShopUpgrade repository has its own task.

## Decisions

- Target framework: **.NET 10 (LTS)**, TFM `net10.0` (ask_user key `target-framework`, answered by the user).
- Scope: all 143 .NET projects in the repository (src, tests, tools), no exclusions.
  `src/Stats.Warehouse/Stats.Warehouse.sqlproj` is an SSDT SQL project, not a .NET project, and is out of scope.
- Open decisions are settled in the upgrade planning Stage interview, not here:
  - NuGetGallery / NuGetCDNRedirect hosting strategy (ASP.NET Core port, SystemWebAdapters bridge);
  - `System.Data.SqlClient` vs `Microsoft.Data.SqlClient`, and the Entity Framework direction;
  - whether multi-target libraries keep a `netstandard2.x` asset next to `net10.0`;
  - replacements for OWIN/MVC5-only packages.
- Any exception to "every project on `net10.0`" needs an explicit recorded user answer and amends this spec.

## Starting point (evidence)

- Frameworks today: `net472` 106, `net472;netstandard2.0` 16, `net472;netstandard2.1` 11, `net10.0` 5, `net8.0` 2, `net6.0` 1,
  plus 2 non-SDK projects on .NET Framework 4.7.2 (`src/NuGetGallery/NuGetGallery.csproj`, `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj`).
- `global.json` pins SDK `8.0.318` (`rollForward: latestMajor`). Central package management in `Directory.Packages.props`.
- CI: `.github/workflows/nugetgallery-ci.yml`, `.pipelines/NuGetGallery-CI.yml`, `.pipelines/NuGetGallery-CI-dnceng.yml`, driven by `build.ps1`, `build.shared.ps1`, `test.ps1`.
- Solutions: `NuGetGallery.sln`, `NuGet.Jobs.sln`, `NuGet.Server.Common.sln`, `NuGetGallery.FunctionalTests.sln`, `NuGet.Jobs.FunctionalTests.sln`, `NuGetGallery.Aspire.slnx`.
- A synthesis from an earlier work item is at `../../assessment.md` (written at commit `29a8888`; HEAD is now `8415738`).
  Its assessment IDs belong to other tasks. Planning must confirm with `assessment_get` whether they can be reused at the
  current HEAD; otherwise new scans run.

## Delivery shape

Assessment first (scan Tasks plus synthesis, or a verified reused assessment), then the upgrade planning Stage
(interview, decision spikes, dependency-ordered waves, final validation Stage). Waves follow project-reference layering:
leaf libraries, then shared libraries and test helpers, then job executables, then the NuGetGallery host and its dependents.

## Acceptance criteria

1. Every one of the 143 in-scope project files declares `net10.0` in `TargetFramework`/`TargetFrameworks`, and none declares `net4*`, `netcoreapp*` or `net5.0` to `net9.0` (recursive search of `*.csproj` under `src`, `tests`, `tools`).
2. `src/NuGetGallery/NuGetGallery.csproj` and `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj` are SDK-style (`<Project Sdk=...>`), and no project file contains `TargetFrameworkVersion`.
3. `global.json` pins a .NET 10 SDK (`10.0.x`) with `allowPrerelease: false`.
4. No CI pipeline, build script, Dockerfile or Aspire asset in the repository installs or pins a .NET SDK or runtime older than 10.
5. Each solution file and `NuGetGallery.Aspire.slnx` restores and builds from a clean state (no `bin`/`obj`) with the .NET 10 SDK, with zero errors.
6. Unit test projects show no new failures against a baseline recorded before any code change; every remaining failure is listed with its baseline status.
7. Restore reports no NU1202 or NU1701 for any package in `Directory.Packages.props` or any `PackageReference`.
8. The upgraded `NuGetGallery` host starts on .NET 10 with local development configuration and returns HTTP 200 for the home page; `NuGetCDNRedirect` starts and returns its redirect. The evidence is recorded, or a named environment blocker is.
9. The hosting, data access, library targeting and package replacement decisions are each recorded with answer and evidence before code-changing waves start.
10. A per-project final inventory (path, old TFM, new TFM, project format) is committed under this task's documents folder.
