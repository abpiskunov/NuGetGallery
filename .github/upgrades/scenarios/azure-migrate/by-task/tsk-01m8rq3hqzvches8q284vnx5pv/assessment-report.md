# Azure migration assessment results — NuGetGallery.sln (non-test projects)

- Assessment: `assessment_01M8RRHA33T0GRCNER2EV8PNWC` (status: completed)
- Target: `Any` (cross-target; no agreed specific Azure target)
- Intent: assessment only — no application edits
- Source revision: `8415738427c9768a275e8e32c9c583fd08c668fe` (branch base, `origin/main`)
- Scan publication key: `appcat-80C0F82DCE113BE2-4ce614dc8a3b48cb87bda4e3718c5545`
  (revision `4415`), 31 projects, 383 incidents
- Enrichment publication key: `azure-enrichment-64331fe59cdb2a06cbdbc1b68d71e1fb58feef154e07a0224ed9c7294bc829d3`
  (revision `4416`), status `completed`: 7 landing proposals, 0 secret observations

Earlier attempts (`assessment_01M8RQ9G97PB05T0T1A7QBHZX4`, `assessment_01M8RQEZNQK80CASX8ZEGAT8B1`,
`assessment_01M8RQKYR71JZ39980H3BV29BP`) failed during restore on NU1903. The
host restore configuration was fixed (answer to `nugetgallery-restore-audit`)
and this run used the same 31-project scope.

## Scope

Expected units: the 31 non-test projects in `NuGetGallery.sln` (all under `src/`).
Observed units: all 31. No missing projects and no extra projects.

Exclusions: projects under `tests/`, `NuGet.Jobs.sln`, and the functional-test solutions.

## Findings by category

The counts are finding nodes (rule × project), not individual incidents.

| Category | Finding nodes |
|---|---|
| hosting | 10 |
| data | 7 |
| identity | 7 |
| storage | 7 |
| logging | 1 |
| uncategorized | 9 |

Most frequent rules: `Database.0003` (7 projects), `Perf.0001` (7), `HTTP.0001` (6),
`Local.0003` (3), `Security.0002`/`Security.0003`/`Local.0006`/`SMTP.0001` (2 each),
`IIS.0001` (NuGetGallery web app), `Scale.0001`, `Scale.0003`, `Identity.0002`,
`Security.0004`, `Security.0103`, `Logging.0102`, `Local.0007`, `Local.0012`,
`Connection.0001`.

## Proposed Azure landing

All deployable projects target .NET Framework 4.7.2, so they need a Windows host.

| Project | Proposed service | Basis |
|---|---|---|
| src/NuGetGallery (ASP.NET MVC/Web API, IIS/OWIN) | **Not published** — App Service (Windows) is the best fit from source | See the gap below |
| src/AccountDeleter | AppService.Windows.WebJobs | `JobRunner.Run` long-running job; Service Bus and blob (MSI) dependencies; `WebJobType=Continuous` |
| src/GitHubVulnerabilities2Db | AppService.Windows.WebJobs | `JobRunner.Run`; SQL and Blob Storage |
| src/GitHubVulnerabilities2v3 | AppService.Windows.WebJobs | `JobRunner.Run`; Key Vault signer and Blob Storage |
| src/VerifyGitHubVulnerabilities | AppService.Windows.WebJobs | `JobRunner.Run`; SQL and Key Vault (managed identity) |
| src/DatabaseMigrationTools | AppService.Windows.WebJobs (triggered) | `JobRunner.RunOnce` EF migrations using SQL access tokens; it could also run as a deployment pipeline step |
| src/GalleryTools | ContainerInstances.Windows | Operator CLI (`CommandLineApplication`) that reads and writes local files |
| src/VerifyMicrosoftPackage | ContainerInstances.Windows | Operator CLI that reads local package files |

Libraries get no landing proposal.

### Gap: NuGetGallery web app landing

`src/NuGetGallery/NuGetGallery.csproj` is a legacy (non-SDK) ASP.NET Web Application
project (ProjectTypeGuid `{349c5851-…}`, `OutputType=Library`). The enrichment
publisher rejected its landing proposal (`invalid_evidence`): it only recognizes
Web SDK projects or executable projects as deployable. The project's configuration
files were still inspected. The source points to Azure App Service (Windows):

- WebHost and Application Insights Web packages
- `HostingEnvironment.QueueBackgroundWorkItem` in `App_Start/AppActivator.cs`
- the OWIN SystemWeb pipeline
- an existing `Web.AppService.config` transform

Migration planning should treat this as a recommendation that has not been published to the graph.

## Configuration files inspected (secrets classification)

- `src/NuGetGallery/Web.config`
- `src/NuGetGallery/Web.AppService.config`
- `src/NuGetGallery/Web.Release.config`
- `src/NuGetGallery/Web.Debug.config`
- `src/NuGetGallery/ApplicationInsights.config`
- `src/NuGetGallery/api/Web.config`
- `src/AccountDeleter/app.config`
- `src/GalleryTools/App.config`

Result: 0 secret observations. This is a bounded read, not proof that the code contains no secrets.

## Limitations

- The analyzer reports partial inventory and findings coverage for every project. A missing finding does not mean the issue is absent.
- The CLI report omits the CLI version and source revision. The revision above comes from the git checkout.
- Restore and build may traverse ProjectReferences outside the selected roots.
- This assessment does not prove remediation, runtime behavior, or a successful Azure deployment.
