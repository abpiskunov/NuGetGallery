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

## Enrichment

Five `AppService.Windows` proposals were published. Live `azure.source_publication` backreferences show these graph change sets:

- gcs_01M8RZ0W980NY887FTNHWNA1C9
- gcs_01M8RZ1B51QRYSGQMY30QXDWGQ
- gcs_01M8RZ24RFE3MGFJC7WG38VRV9
- gcs_01M8RZ24ZYC8CS7DTPQ2HKN3XC
- gcs_01M8RZ25DP8TCY45XB7BYZKQBZ

Projects: AccountDeleter, StatusAggregator, Gallery.Maintenance, DatabaseMigrationTools, NuGet.Services.SearchService.Core. The execution report recorded only abbreviated enrichment keys (`azure-enrichment-222dcd23`, `-345c979d`, `-7b6ff6e8`, `-386653a1`, `-f0fb9cd6`); full keys were not retained and could not be recovered, so per-project pairing with change sets is not asserted.

A separate bounded call returned `no_observations` after inspecting 6 config files (GalleryTools, NuGetCDNRedirect, AppHost, NuGetGallery config). `no_observations` is not proof of no secrets; the live secrets lens shows zero positive observations.

## Gaps and limitations

- **Gallery.CredentialExpiration**: deployable net472 Continuous WebJob (csproj lines 3-5, Program.cs line 13). Enrichment evidence was refused `scope_mismatch`; no proposal exists. The host closed the assessment after enrichment, and a closed assessment cannot be enriched; fixing this needs a fresh assessment of this unit, which was not authorized here. Candidate for migration planning: AppService.Windows WebJob.
- **NuGetGallery and NuGetCDNRedirect**: legacy System.Web/OWIN ASP.NET web apps declared with Library output type; the publisher refused them as non-workloads. Not retargeted. Likely AppService.Windows; to be decided in migration planning.
- GalleryTools, AppHost, AppHost.Tools: developer/operational tooling; Search.Web: library. No proposals.
- A final `assessment_report_progress` was refused (twice) because the host had already ended the assessment; the only progress message is the automatic publication update.
- Reports do not certify complete inventory, dependency or incident coverage, and do not prove Azure readiness.
