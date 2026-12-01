# Azure migration assessment: Gallery web + shared libraries (scan 1)

No application edits were made. Findings stay in the live graph; this file cites receipts only.

## Scope
- Repository: abpiskunov/NuGetGallery, source revision `8415738427c9768a275e8e32c9c583fd08c668fe` — the HEAD (= origin/main = branch base) at scan time. Later commits on this branch add only this documentation file; they are not the assessed revision.
- Source: Solution (exact `projectPaths`), target `Any`.
- Assessment: `assessment_01M8RSHHEG4T17DZWNR87YV85R` (bound to the 31 unit keys). An earlier assessment `assessment_01M8RSFX468918CW7H84J7WN4D` was cancelled for scope mismatch (no units) and is not evidence.
- Expected units (31): NuGetGallery, NuGetGallery.Services, NuGetGallery.Core, AccountDeleter, DatabaseMigrationTools, GalleryTools, GitHubVulnerabilities2Db, GitHubVulnerabilities2V3, VerifyGitHubVulnerabilities, VerifyMicrosoftPackage, NuGet.Jobs.Common, Validation.Common.Job, NuGet.Services.{CatalogValidation, Configuration, Contracts, Cursor, DatabaseMigration, Entities, FeatureFlags, KeyVault, Licenses, Logging, Messaging, Messaging.Email, Owin, ServiceBus, Sql, Storage, Validation, Validation.Issues, GitHub}.
- Exclusions: all test projects and every project outside this partition (other scans own them).
- Observed vs expected: 31 observed, 0 missing, 0 extra. The raw report spells the folder `Github`; publication resolved it to the canonical `GitHub` unit.

## Receipts
- Scan publication: `appcat-F386A8B50C9025CB-21746eb4004e4a82aa8a3f66296091a5`, revision 4500, `published: true`; 383 emitted observations; 41 distinct analyzer finding nodes in the scoped graph, all target `Any`.
- Enrichment: status `completed`, key `azure-enrichment-52aed49d45270dcbeb5b66155fb5189573567fd7ef2774a8c89d282066ee6621`, revision 4501; 7 landing proposals, 0 positive secret observations.
- Progress reported `done`; assessment finished `completed`.

## Representative rule locations
- IIS.0001: `src/NuGetGallery/Web.config` (file-level)
- SMTP.0001: `src/NuGetGallery/App_Start/DefaultDependenciesModule.cs:1023`
- Local.0003: `src/NuGetGallery/Services/FileSystemFileStorageService.cs:237`

## Enrichment inspection
- Landing proposals: 7 `AppService.Windows` proposals for the seven .NET Framework 4.7.2 executables; 17 source evidence references, digests verified.
- Config files inspected (5): `src/AccountDeleter/app.config`, `src/GalleryTools/App.config`, `src/NuGetGallery/ApplicationInsights.config`, `src/NuGetGallery/Web.AppService.config`, `src/NuGetGallery/Web.config`.
- Source files inspected (10, from the enrichment receipt):
  - `src/AccountDeleter/Program.cs`
  - `src/DatabaseMigrationTools/Program.cs`
  - `src/GalleryTools/Program.cs`
  - `src/GitHubVulnerabilities2Db/Job.cs`
  - `src/GitHubVulnerabilities2Db/Program.cs`
  - `src/GitHubVulnerabilities2v3/Job.cs`
  - `src/GitHubVulnerabilities2v3/Program.cs`
  - `src/VerifyGitHubVulnerabilities/Job.cs`
  - `src/VerifyGitHubVulnerabilities/Program.cs`
  - `src/VerifyMicrosoftPackage/Program.cs`
- Total inspected: 15 files (5 configs + 10 sources). Other configs and files were not inspected, so `no secrets observed` is not proof of absence.

## Limitations
- All 31 units have partial inventory and findings coverage (the analyzer's normal claim); not a certification of complete coverage.
- **Gallery hosting gap:** `NuGetGallery.csproj` declares `OutputType Library` alongside the web project GUID and WebApplication targets. The enrichment reader accepted no landing for it, so it was enriched with configs only. Its Azure service (likely App Service) is unresolved and needs a decision in migration planning.
- Assessment does not prove remediation, runtime behavior or deployment.
- The `scan-partition.md` named in the task is not present in the checkout.
