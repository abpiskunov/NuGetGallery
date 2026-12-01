# NuGetGallery Azure migration: investigation

Commit inspected: `8415738427c9768a275e8e32c9c583fd08c668fe` (main).

## Decisions
- Hosting target (answered, key `hosting-target`): **App Service (Windows) + WebJobs**. Assessment target `AppService.Windows`.
- Intent: full migration (assessment first, then migration planning).

## What is already on main (earlier work item, PRs #3-#9)
- `src/NuGetGallery/Web.AppService.config`, `docs/AppServiceSettings.md`: App Service settings, health/warmup.
- `build/WebJob.targets`: 31 JobRunner jobs packaged as Windows WebJobs (`webjob-packaging.md`).
- Job guard via blob lease (`job-guard.md`), additive-only schema policy and CI check.
- Cutover and rollback runbook (`cutover-rollback-runbook.md`).
- Not present: infrastructure as code (no Bicep, Terraform or `azure.yaml`), deployment workflow (CI builds and tests only), any Azure deployment or validation.

The earlier Azure migration assessment belongs to a different work item and is not in this work item's graph, so it cannot be reused as a live receipt. A new assessment is needed.

## Assessment sizing
143 projects: 81 under `src/` and `tools/`, 62 under `tests/` (excluded because they are not deployed). An earlier analyzer run could not load `NuGetGallery.csproj` and `NuGetCDNRedirect.csproj` (non-SDK web projects), and scans of 47-48 projects timed out. Proposed: three disjoint scans plus a synthesis task.

| Scan | Projects | Count |
|---|---|---|
| W, web hosts | `src/NuGetGallery`, `src/NuGetCDNRedirect`, `src/NuGetGallery.Core`, `src/NuGetGallery.Services`, `src/NuGetGallery.AppHost`, `src/NuGetGallery.AppHost.Config`, `src/NuGetGallery.AppHost.Tools`, `src/GalleryTools`, `src/DatabaseMigrationTools` | 9 |
| J1 | the remaining `src/` projects whose sorted path runs from `src/AccountDeleter` to `src/NuGet.Services.SearchService.Core` | 37 |
| J2 | the remaining `src/` projects from `src/NuGet.Services.ServiceBus` to `src/VerifyMicrosoftPackage`, plus `tools/AzureSqlConnectionTest` | 35 |
