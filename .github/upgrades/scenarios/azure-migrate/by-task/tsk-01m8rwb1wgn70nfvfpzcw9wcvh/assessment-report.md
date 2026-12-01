# Azure migration assessment results: NuGetGallery.sln (assessment only)

No application edits were made. Source revision: `8415738427c9768a275e8e32c9c583fd08c668fe` (`main`).

## Scope and target

- Assessment `assessment_01M8RWEG8S177S6MQFJYPT0ZWJ`, target `Any`, source `Solution`, exact `projectPaths`.
- Expected: the 31 non-test projects of `NuGetGallery.sln` (all under `src/`). Observed: the same 31, with no missing or extra projects.
- Excluded: `*.Facts` / `*.Tests` projects and `NuGet.Jobs.sln`.
- An earlier attempt (`assessment_01M8RWC78N924DQ9RC9SXXDG0V`) lacked typed units, got `scope_mismatch` and was cancelled with nothing published. It is not counted.
- Analyzer publication: `appcat-2FFF2C22DDE7E022-45cefaeceb5943f2a163ab829ccb7917`, revision 4769, `published: true`.
- Enrichment: `azure-enrichment-d785e2afc4f21b6e6a0208a589d52ec06c901f5228821e849c21e9e7d9356119`, revision 4770, `completed`.
- Lifecycle: completed, with NuGetGallery reported done at 100%.

## Findings

The analyzer acknowledged 383 raw incidents, which the graph groups into 41 analyzer finding nodes. Enrichment separately added 7 `Azure.Landing` proposal nodes, so the graph holds 48 nodes for this assessment. Counts are not summed across projects or scans.

Analyzer finding nodes only (41 in total; the 7 `Azure.Landing` nodes are excluded and listed separately below):

| Category | Analyzer nodes | Required | Potential | Optional | Places |
|---|---|---|---|---|---|
| hosting | 10 | 1 | 0 | 9 | 30 |
| other (HTTP/SMTP/connection) | 9 | 0 | 9 | 0 | 102 |
| data | 7 | 0 | 0 | 7 | 30 |
| identity | 7 | 1 | 2 | 4 | 86 |
| storage | 7 | 0 | 6 | 1 | 102 |
| logging | 1 | 0 | 0 | 1 | 1 |

Landing proposals from enrichment are separate: 7 `Azure.Landing` nodes (graph category hosting, optional, 15 evidence places in total). They are recommendations, not analyzer findings.

Significant rules and where they sit:

The project lists below give project ownership, not finding location, except where a file is named.

- Owned by the `NuGetGallery` project only: `IIS.0001` (the one required hosting item), `Scale.0001`, `Scale.0003`, `Connection.0001`, `Local.0007`, `Local.0012`, `Security.0004`, `Security.0103`, `Identity.0002` (the one required identity item) and `Logging.0102`.
  - `IIS.0001` and `Identity.0002` have file evidence in `src/NuGetGallery/Web.config`, without a reliable line.
  - `Logging.0102` is located at `src/NuGetGallery/App_Start/DefaultDependenciesModule.cs:110` (analyzer-reported line; the logger configuration call is on line 111).
- `Security.0002`/`0003` are in `NuGetGallery` and `GalleryTools`.
- `Local.0003`/`0006` (local file system) are in `NuGetGallery` and `GalleryTools`. `Local.0003` is also in `VerifyMicrosoftPackage`.
- `Database.0003` is in 7 projects: AccountDeleter, DatabaseMigrationTools, GalleryTools, GitHubVulnerabilities2Db, NuGet.Services.DatabaseMigration, NuGetGallery and VerifyGitHubVulnerabilities.
- `HTTP.0001` is in 6 projects: GalleryTools, GitHubVulnerabilities2Db, GitHubVulnerabilities2V3, NuGet.Services.Cursor, NuGetGallery and VerifyGitHubVulnerabilities.
- `SMTP.0001` is in AccountDeleter and NuGetGallery.
- `Perf.0001` is in the 6 exe projects plus NuGetGallery.

Per-project inventory and findings coverage is partial for all 31 units. This is the analyzer's normal claim and is not a certification of complete coverage.

## Landing recommendations

### NuGetGallery web app: App Service (Windows)

This is a recommendation, **not graph-published**. Enrichment refused the project because it is a legacy .NET Framework 4.7.2 ASP.NET web project declared with `OutputType` Library, so the publisher does not treat it as declaratively deployable.

It is still a deployable web app. `src/NuGetGallery/NuGetGallery.csproj` lines 13, 18 and 2394 show the web project type, .NET Framework 4.7.2 and the web application targets. `Web.config` and `Web.AppService.config` are present, and `docs/AppServiceSettings.md` already describes running it on App Service (Windows).

- Do not edit the project just to satisfy the publisher.
- `IIS.0001`, local-storage (`Local.*`) and `Scale.*` findings must be addressed during migration planning.

### Seven net472 executables: Windows WebJob (published)

These are `AppService.WebJob.Windows` proposals. The eight cited source references were verified against path, line and SHA-256 digest.

- **Recurring or continuous jobs:** AccountDeleter, GitHubVulnerabilities2Db, GitHubVulnerabilities2V3 and VerifyGitHubVulnerabilities. These suit scheduled or continuous WebJobs. `src/VerifyGitHubVulnerabilities/README.md:3` describes VerifyGitHubVulnerabilities as a recurring monitoring job, and `src/VerifyGitHubVulnerabilities/Program.cs:13` calls `JobRunner.Run`, which keeps running unless given a once argument.
- **RunOnce database migrator:** DatabaseMigrationTools. This is a one-shot run that could instead be a pipeline step.
- **Operator-invoked tools:** GalleryTools and VerifyMicrosoftPackage. These are not recurring jobs, so a WebJob is a weak fit. A pipeline or VM-hosted tool may suit them better.

The WebJob choice is unverified. ACA cannot run net472. AKS.Windows is the alternative if WebJobs do not suit.

### Libraries

The 23 library projects (NuGet.Services.\*, NuGetGallery.Core, NuGetGallery.Services, NuGet.Jobs.Common, Validation.Common.Job and so on) get no proposal.

## Configuration inventory

The enrichment receipt acknowledged 12 inspected files across eight projects: five configuration files and seven source evidence files.

Configuration files (secret inventory):

- `src/AccountDeleter/app.config`
- `src/GalleryTools/App.config`
- `src/NuGetGallery/ApplicationInsights.config`
- `src/NuGetGallery/Web.AppService.config`
- `src/NuGetGallery/Web.config`

Source evidence files (landing proposals, not part of the secret inventory):

- `src/AccountDeleter/Program.cs`
- `src/DatabaseMigrationTools/Program.cs`
- `src/GalleryTools/Program.cs`
- `src/GitHubVulnerabilities2Db/Program.cs`
- `src/GitHubVulnerabilities2v3/Program.cs`
- `src/VerifyGitHubVulnerabilities/Program.cs`
- `src/VerifyMicrosoftPackage/Program.cs`

Results:

- Positive secret observations: **0**.
- Not inspected: `Web.Debug.config`, `Web.Release.config`, and the CatalogValidation and Validation `app.config` files. Zero observed secrets does not cover these files, and `no_observations` is not proof that none exist.

## Limitations

- Partial analyzer coverage on all 31 units.
- Assessment does not prove remediation, runtime behaviour or deployability on Azure.
- The WebJob choices and the NuGetGallery App Service recommendation need confirmation, including hosting-target sign-off, in migration planning.
