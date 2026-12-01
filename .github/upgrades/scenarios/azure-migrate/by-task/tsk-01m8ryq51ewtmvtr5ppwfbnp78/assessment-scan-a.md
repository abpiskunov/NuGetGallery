# Azure migration assessment scan A: web/gallery-adjacent

- Assessment: `assessment_01M8RYRFDRF7G11R90HYZE3V5M` (status completed, repository done)
- Target: `Any` (mixed destinations allowed), source `Solution`, 12 exact `projectPaths`
- Source revision: `8415738427c9768a275e8e32c9c583fd08c668fe` (checkout unchanged, no application edits)
- AppCAT publication: `appcat-2673A6B0A10D68AB-c54b07f703fe434a8b3558e9526a08ab`, revision 5117, published true

## Units: expected vs observed

Expected 12, observed 12, missing none, extra none. Coverage is partial for all 12 (analyzer's normal claim; absence is not resolution).

- src/NuGetGallery/NuGetGallery.csproj
- src/NuGetCDNRedirect/NuGetCDNRedirect.csproj
- src/AccountDeleter/AccountDeleter.csproj
- src/StatusAggregator/StatusAggregator.csproj
- src/NuGetGallery.AppHost/NuGetGallery.AppHost.csproj
- src/NuGetGallery.AppHost.Tools/NuGetGallery.AppHost.Tools.csproj
- src/NuGet.Services.SearchService.Core/NuGet.Services.SearchService.Core.csproj
- src/Microsoft.PackageManagement.Search.Web/Microsoft.PackageManagement.Search.Web.csproj
- src/Gallery.CredentialExpiration/Gallery.CredentialExpiration.csproj
- src/Gallery.Maintenance/Gallery.Maintenance.csproj
- src/GalleryTools/GalleryTools.csproj
- src/DatabaseMigrationTools/DatabaseMigrationTools.csproj

Exclusions: every project outside this list (owned by scans B and C). Not assigned to any scan: `NuGet.Services.Metadata.Catalog.Monitoring` (likely library; synthesis to confirm).

## Finding counts (two different measures)

- Scan receipt reported 418 analyzer findings.
- Live graph `assessor = appcat` finding nodes for this assessment: 50.
- These are not equivalent (the graph deduplicates by rule/location); synthesis must not add or equate them.

## Significant rules and locations

Source: live graph, `assessor = appcat`, `core.assessment = assessment_01M8RYRFDRF7G11R90HYZE3V5M`, graph revision 5242. Category totals (finding nodes, one per rule per project): config 2, data 7, hosting 13, identity 9, logging 1, storage 11, uncategorized 7 (= 50).

Severity is the graph's `core.severity` (`reportedSeverity` in parentheses). "places" is the finding's place count; 0 means a file-level or project-level incident with no navigable line. Locations are sample lines from the `assessment_places` lens, not complete lists.

| Rule | Category | Severity | Project (places) | Sample locations |
|---|---|---|---|---|
| IIS.0001 Application Request Routing | hosting | required (high) | NuGetGallery (0) | file-level only (rewrite/ARR config) |
| Identity.0002 Windows authentication | identity | required (high) | NuGetGallery (0) | file-level only |
| SMTP.0001 SMTP connections | — | potential (warning) | NuGetGallery (65), AccountDeleter (13), Gallery.CredentialExpiration (7) | src/NuGetGallery/App_Start/DefaultDependenciesModule.cs:1023, :1043; src/NuGetGallery/Controllers/AuthenticationController.cs:418; src/AccountDeleter/AccountDeleteMessageHandler.cs:92-94; src/Gallery.CredentialExpiration/CredentialExpirationEmailBuilder.cs:47, :53, :63 |
| Security.0004 password-based credentials | identity | potential (warning) | NuGetGallery (2) | src/NuGetGallery/App_Start/DefaultDependenciesModule.cs:1032 (`NetworkCredential`) |
| Security.0103 certificate management | identity | potential (warning) | NuGetGallery (3), StatusAggregator (4) | src/NuGetGallery/Areas/Admin/Authentication/AdminApiBearerAuthenticationHandler.cs:149, :181; src/StatusAggregator/Job.cs:343, :354, :361 |
| Security.0003 hardcoded sensitive data | identity | optional (low) | NuGetGallery (72), GalleryTools (9), StatusAggregator (1) | src/StatusAggregator/Job.cs:351 |
| Security.0002 connection strings without config builders | identity | optional (low) | NuGetGallery (0), GalleryTools (0) | file-level only |
| Connection.0001 connection string | — | potential (warning) | NuGetGallery (0) | file-level only |
| Scale.0003 MachineKey | hosting | optional (low) | NuGetGallery (3) | src/NuGetGallery/Infrastructure/CookieTempDataProvider.cs:80, :119; src/NuGetGallery/Services/FormsAuthenticationService.cs:42 |
| Scale.0001 static content | hosting | optional (low) | NuGetGallery (0), NuGetCDNRedirect (0) | file-level only |
| Perf.0001 synchronous API usage | hosting | optional (low) | GalleryTools (11), NuGetGallery (9), AccountDeleter (3), DatabaseMigrationTools, Gallery.CredentialExpiration, Gallery.Maintenance, Search.Web, AppHost, StatusAggregator (1 each) | — |
| Local.0003 local/network IO | storage | potential (warning) | NuGetGallery (32), GalleryTools (29), AppHost (14), AppHost.Tools (4) | — |
| Local.0006 hardcoded URLs | storage | potential (warning) | NuGetGallery (28), AppHost (4), GalleryTools (2) | — |
| Local.0007 local OS environment | storage | potential (warning) | NuGetGallery (1), AppHost (4) | src/NuGetGallery/Helpers/HostMachine.cs:18 |
| Local.0012 local process start | storage | optional (low) | NuGetGallery (1), AppHost (2) | src/NuGetGallery/App_Start/OwinStartup.cs:231 |
| HTTP.0001 external HTTP access | — | potential (warning) | NuGetGallery (8), GalleryTools (6), AppHost.Tools (2) | — |
| Database.0003 System.Data.SqlClient | data | optional (low) | NuGetGallery (9), DatabaseMigrationTools (8), GalleryTools (6), Gallery.Maintenance (5), AppHost (4), AccountDeleter (2), Gallery.CredentialExpiration (1) | src/DatabaseMigrationTools/CatalogValidationDbMigrationContext.cs:15; GalleryDbMigrationContext.cs:14; MigrationContextFactory.cs:21 |
| Configuration.0003 local app configuration | config | potential (warning) | SearchService.Core (0), AppHost (0) | file-level only |
| Logging.0102 Serilog | logging | optional (low) | NuGetGallery (1) | — |

The two `required` findings (IIS.0001, Identity.0002) are both on NuGetGallery, which has no landing proposal (see gaps).

## Enrichment

Five `AppService.Windows` proposals were published from publication `appcat-2673A6B0A10D68AB-c54b07f703fe434a8b3558e9526a08ab`. Each live `azure.workload` node carries an `azure.source_digest`; each digest equals the SHA256 of that project's `.csproj` at the source revision, which pairs the proposals with projects:

| Project | Workload kind | Service | Graph change set |
|---|---|---|---|
| src/AccountDeleter/AccountDeleter.csproj | Executable application | AppService.Windows | gcs_01M8RZ0W980NY887FTNHWNA1C9 |
| src/StatusAggregator/StatusAggregator.csproj | Executable application | AppService.Windows | gcs_01M8RZ1B51QRYSGQMY30QXDWGQ |
| src/NuGet.Services.SearchService.Core/NuGet.Services.SearchService.Core.csproj | ASP.NET application | AppService.Windows | gcs_01M8RZ24RFE3MGFJC7WG38VRV9 |
| src/DatabaseMigrationTools/DatabaseMigrationTools.csproj | Executable application | AppService.Windows | gcs_01M8RZ24ZYC8CS7DTPQ2HKN3XC |
| src/Gallery.Maintenance/Gallery.Maintenance.csproj | Executable application | AppService.Windows | gcs_01M8RZ25DP8TCY45XB7BYZKQBZ |

The execution report kept only abbreviated enrichment keys (`azure-enrichment-222dcd23`, `-345c979d`, `-7b6ff6e8`, `-386653a1`, `-f0fb9cd6`). The full keys were not retained; the change sets above are the durable receipts.

### Config files inspected

A separate bounded call returned `no_observations` and reported 6 inspected config files, drawn from the GalleryTools, NuGetCDNRedirect, NuGetGallery.AppHost and NuGetGallery folders. **The exact list of 6 was not retained** in any receipt or artifact, so no specific file can be called inspected.

Candidate config files at the source revision (all must be treated as **unknown/uninspected** for secrets; this is not evidence of zero secrets):

- In the folders the bounded call covered (13 candidates, 6 of them inspected, which 6 unknown): src/GalleryTools/App.config; src/NuGetCDNRedirect/ApplicationInsights.config, Web.config, Web.Debug.config, Web.Release.config; src/NuGetGallery.AppHost/appsettings.json, appsettings.Development.json, aspire.config.json; src/NuGetGallery/ApplicationInsights.config, Web.config, Web.AppService.config, Web.Debug.config, Web.Release.config.
- In other scan-A project folders (not part of the bounded call, uninspected): src/AccountDeleter/app.config; src/NuGet.Services.SearchService.Core/appsettings.json, appsettings.Development.json, web.config.

The live secrets section shows zero positive observations; given the above, synthesis must not read that as "no secrets".

## Gaps and limitations

- **Gallery.CredentialExpiration**: deployable net472 Continuous WebJob (csproj lines 3-5, Program.cs line 13). Enrichment evidence was refused `scope_mismatch`; no proposal exists. The host closed the assessment after enrichment, and a closed assessment cannot be enriched; fixing this needs a fresh assessment of this unit, which was not authorized here. Candidate for migration planning: AppService.Windows WebJob.
- **NuGetGallery and NuGetCDNRedirect**: legacy System.Web/OWIN ASP.NET web apps declared with Library output type; the publisher refused them as non-workloads. Not retargeted. Likely AppService.Windows; to be decided in migration planning.
- GalleryTools, AppHost, AppHost.Tools: developer/operational tooling; Search.Web: library. No proposals.
- A final `assessment_report_progress` was refused (twice) because the host had already ended the assessment; the only progress message is the automatic publication update.
- Reports do not certify complete inventory, dependency or incident coverage, and do not prove Azure readiness.
