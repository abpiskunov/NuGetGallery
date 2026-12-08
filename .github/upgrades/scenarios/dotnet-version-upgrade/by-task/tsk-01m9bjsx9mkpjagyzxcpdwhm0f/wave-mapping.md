# NuGetGallery .NET 10 upgrade: project-to-wave mapping

Task tsk_01M9BJSX9MKPJAGYZXCPDWHM0F (upgrade planning Stage). Target: .NET 10 (LTS, `net10.0`). Source: synthesis Task tsk_01M9BK689X3NRJF9PE5BYDTE8F, report art_01M9BNCK9V3CKWE2WA4FTZCPQ9, commit 8415738427. Scan assessments: assessment_01M9BK79N9ZXK6Q62CPRYBBCA7, assessment_01M9BK7JSZ8EDGRE3GRF1B7JBF, assessment_01M9BK7WJY2Z0CC9A8SPGTRFZQ, assessment_01M9BKC2WZW0GKSWA0KCM26W97, assessment_01M9BKK1KWGPNJ57E9GK6FSEQD, assessment_01M9BKKJ1JK0Y5K1SM5WZTSVMF. Spec: art_01M9BNYZEEC0G3ADH5Z2VCB31S (this Stage), parent spec art_01M9BJNS66H15BN6X49N5C6NHK. User decisions: pinned note not_01M9BP2ZR412R5D9B1ZEKTDT8C ("NuGetGallery .NET 10 decisions").

## Verification

- Projects: 143 of 143 `git ls-files "*.csproj"` paths assigned, 0 missing, 0 duplicated. `src/Stats.Warehouse/Stats.Warehouse.sqlproj` (SSDT) is not a .NET project and is not counted.
- Ordering: all 258 `ProjectReference` edges were checked; for every edge the referenced project is in the same wave or in a transitive `dependsOnOrdinals` prerequisite of the referencing project's wave. 0 violations.
- Aspire: `NuGetGallery.AppHost` references Ng, Catalog2Registration, Catalog2AzureSearch, Db2AzureSearch, Auxiliary2AzureSearch and SearchService.Core as Aspire project resources (launched, not compiled against). They are marked below; their waves are prerequisites of the AppHost wave anyway.
- Transitional: the project is referenced by a project in a later wave, so under `multi-target-policy` it keeps `net472` (or `netstandard2.0`) next to `net10.0` until Wave 6 removes it. Aspire-only references do not require it.
- Recorded exception (note not_01M9BP2ZR412R5D9B1ZEKTDT8C): the classic NuGetGallery host may stay on net472 while the SystemWebAdapters + YARP port is in progress; the "no net4x" check lists it as an explicit exception until the port is done, and Wave 6 then keeps net472 only on libraries it still consumes.

## Waves and edges (plan ordinals)

| Ordinal | Step | Depends on | Projects |
|---|---|---|---|
| 0 | S1 legacy-package-replacements (decision spike, read_only) | none | 0 |
| 1 | S2 SystemWebAdapters + YARP feasibility (decision spike, read_only) | none | 0 |
| 2 | S3 EF6 6.5 + Microsoft.Data.SqlClient (decision spike, read_only) | none | 0 |
| 3 | Wave 0 - build foundation | none | 2 |
| 4 | Wave 1 - leaf libraries | 3 (Wave 0), 2 (S3 EF6 6.5 + Microsoft.Data.SqlClient) | 41 |
| 5 | Wave 2 - mid libraries (NuGetGallery.Core/Services, Catalog, Jobs.Common, Validation.Common.Job) and shared test helpers | 4 (Wave 1), 0 (S1 legacy-package-replacements), 1 (S2 SystemWebAdapters + YARP feasibility), 2 (S3 EF6 6.5 + Microsoft.Data.SqlClient) | 16 |
| 6 | Wave 3a - Gallery-side jobs | 5 (Wave 2), 0 (S1 legacy-package-replacements) | 14 |
| 7 | Wave 3b - Stats, storage and monitoring jobs | 5 (Wave 2), 0 (S1 legacy-package-replacements) | 14 |
| 8 | Wave 3c - validation pipeline | 5 (Wave 2), 0 (S1 legacy-package-replacements) | 20 |
| 9 | Wave 3d - catalog and search ingestion jobs (incl. AzureSearch library) | 5 (Wave 2), 0 (S1 legacy-package-replacements) | 16 |
| 10 | Wave 4 - search service | 9 (Wave 3d) | 5 |
| 11 | Wave 5a - NuGetCDNRedirect port | 3 (Wave 0) | 1 |
| 12 | Wave 5b - NuGetGallery host, Gallery tools and Aspire AppHost | 5 (Wave 2), 6 (Wave 3a), 10 (Wave 4), 11 (Wave 5a), 0 (S1 legacy-package-replacements), 1 (S2 SystemWebAdapters + YARP feasibility), 2 (S3 EF6 6.5 + Microsoft.Data.SqlClient) | 14 |
| 13 | Wave 6 - consolidation (drop transitional net472/netstandard targets) | 12 (Wave 5b), 6 (Wave 3a), 7 (Wave 3b), 8 (Wave 3c) | 0 |
| 14 | Final validation | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 | 0 |

Wave 0 also makes `tools/Seed-FunctionalTestData.ps1` independent of the GalleryTools target framework (today it hard-codes `net472`); Wave 5b verifies it after GalleryTools moves. Wave 6 owns no project of its own: it edits the TargetFrameworks of the transitional projects listed below once their last net472 consumer has moved.

## Wave 0 - build foundation (ordinal 3)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGetGallery.AppHost.Config/NuGetGallery.AppHost.Config.csproj | net10.0 | no |  |
| src/NuGetGallery.AppHost.Tools/NuGetGallery.AppHost.Tools.csproj | net10.0 | no |  |

## Wave 1 - leaf libraries (ordinal 4)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGet.Protocol.Catalog/NuGet.Protocol.Catalog.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Metadata.Catalog (Wave 2), Monitoring.PackageLag (Wave 3b) |
| tests/NuGet.Protocol.Catalog.Tests/NuGet.Protocol.Catalog.Tests.csproj | net472 | yes | later-wave consumers: NuGet.Services.V3.Tests (Wave 3d) |
| src/NuGet.Services.Build/NuGet.Services.Build.csproj | net472 | no |  |
| tests/NuGet.Services.Build.Tests/NuGet.Services.Build.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Contracts/NuGet.Services.Contracts.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Contracts.Tests/NuGet.Services.Contracts.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Entities/NuGet.Services.Entities.csproj | net472;netstandard2.1 | yes | later-wave consumers: NuGetGallery.Core (Wave 2), NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Entities.Tests/NuGet.Services.Entities.Tests.csproj | net472 | no |  |
| src/NuGet.Services.FeatureFlags/NuGet.Services.FeatureFlags.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Jobs.Common (Wave 2), NuGetGallery.Core (Wave 2), NuGetGallery (Wave 5b) |
| tests/NuGet.Services.FeatureFlags.Tests/NuGet.Services.FeatureFlags.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Incidents/NuGet.Services.Incidents.csproj | net472;netstandard2.0 | yes | later-wave consumers: StatusAggregator (Wave 3b) |
| src/NuGet.Services.KeyVault/NuGet.Services.KeyVault.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGetGallery (Wave 5b), SplitLargeFiles (Wave 3c) |
| tests/NuGet.Services.KeyVault.Tests/NuGet.Services.KeyVault.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Licenses/NuGet.Services.Licenses.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Licenses.Tests/NuGet.Services.Licenses.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Status/NuGet.Services.Status.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Revalidate (Wave 3c) |
| tests/NuGet.Services.Status.Tests/NuGet.Services.Status.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Storage/NuGet.Services.Storage.csproj | net472;netstandard2.1 | yes | later-wave consumers: NuGet.Services.Metadata.Catalog (Wave 2), Gallery.CredentialExpiration (Wave 3a), Ng (Wave 3d), NuGet.Jobs.Common (Wave 2), NuGet.Services.Metadata.Catalog.Monitoring (Wave 3d), Stats.PostProcessReports (Wave 3b), Validation.Common.Job (Wave 2) |
| tests/NuGet.Services.Storage.Tests/NuGet.Services.Storage.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Configuration/NuGet.Services.Configuration.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Metadata.Catalog (Wave 2), NuGet.Jobs.Common (Wave 2), NuGetGallery.Services (Wave 2), NuGetGallery (Wave 5b), NuGet.Services.AzureSearch.FunctionalTests (Wave 4), NuGetGallery.FunctionalTests.Core (Wave 5b) |
| tests/NuGet.Services.Configuration.Tests/NuGet.Services.Configuration.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Cursor/NuGet.Services.Cursor.csproj | net472 | yes | later-wave consumers: GitHubVulnerabilities2Db (Wave 5b), GitHubVulnerabilities2V3 (Wave 3a), NuGet.Services.GitHub (Wave 3a), PackageHash (Wave 3c), UpdateBlobProperties (Wave 3c) |
| tests/NuGet.Services.Cursor.Tests/NuGet.Services.Cursor.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Logging/NuGet.Services.Logging.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Metadata.Catalog (Wave 2), NuGet.Jobs.Common (Wave 2), NuGetGallery.Services (Wave 2), NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Logging.Tests/NuGet.Services.Logging.Tests.csproj | net472 | no |  |
| src/NuGet.Services.ServiceBus/NuGet.Services.ServiceBus.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGetGallery (Wave 5b), Validation.Common.Job (Wave 2) |
| tests/NuGet.Services.ServiceBus.Tests/NuGet.Services.ServiceBus.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Sql/NuGet.Services.Sql.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Metadata.Catalog (Wave 2), NuGet.Jobs.Common (Wave 2), NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Sql.Tests/NuGet.Services.Sql.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Status.Table/NuGet.Services.Status.Table.csproj | net472;netstandard2.0 | yes | later-wave consumers: StatusAggregator (Wave 3b) |
| src/NuGet.Services.Validation.Issues/NuGet.Services.Validation.Issues.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGetGallery.Core (Wave 2), NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Validation.Issues.Tests/NuGet.Services.Validation.Issues.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Messaging/NuGet.Services.Messaging.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Messaging.Email (Wave 2), NuGetGallery (Wave 5b), NuGet.Services.Messaging.Email.Tests (Wave 2) |
| tests/NuGet.Services.Messaging.Tests/NuGet.Services.Messaging.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Validation/NuGet.Services.Validation.csproj | net472;netstandard2.1 | yes | later-wave consumers: DatabaseMigrationTools (Wave 5b), NuGet.Services.CatalogValidation (Wave 2), NuGet.Services.Testing.Entities (Wave 2), NuGetGallery.Core (Wave 2), NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Validation.Tests/NuGet.Services.Validation.Tests.csproj | net472 | no |  |
| src/Validation.ContentScan.Core/Validation.ContentScan.Core.csproj | net472 | yes | later-wave consumers: NuGet.Services.Validation.Orchestrator (Wave 3c) |
| src/Validation.ScanAndSign.Core/Validation.ScanAndSign.Core.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGet.Services.Validation.Orchestrator (Wave 3c) |
| src/Stats.AzureCdnLogs.Common/Stats.AzureCdnLogs.Common.csproj | net472 | yes | later-wave consumers: Stats.CDNLogsSanitizer (Wave 3b), Stats.CollectAzureChinaCDNLogs (Wave 3b), Stats.CreateAzureCdnWarehouseReports (Wave 3b) |
| tests/Tests.Stats.AzureCdnLogs.Common/Tests.Stats.AzureCdnLogs.Common.csproj | net472 | no |  |
| tools/AzureSqlConnectionTest/AzureSqlConnectionTest.csproj | net472 | no |  |

## Wave 2 - mid libraries (NuGetGallery.Core/Services, Catalog, Jobs.Common, Validation.Common.Job) and shared test helpers (ordinal 5)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGet.Services.CatalogValidation/NuGet.Services.CatalogValidation.csproj | net472;netstandard2.1 | yes | later-wave consumers: DatabaseMigrationTools (Wave 5b) |
| src/NuGet.Services.Messaging.Email/NuGet.Services.Messaging.Email.csproj | net472;netstandard2.0 | yes | later-wave consumers: NuGetGallery (Wave 5b) |
| tests/NuGet.Services.Messaging.Email.Tests/NuGet.Services.Messaging.Email.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Testing.Entities/NuGet.Services.Testing.Entities.csproj | net472 | no |  |
| src/NuGetGallery.Core/NuGetGallery.Core.csproj | net472;netstandard2.1 | yes | later-wave consumers: Gallery.CredentialExpiration (Wave 3a), GitHubVulnerabilities2V3 (Wave 3a), NuGetGallery (Wave 5b) |
| tests/NuGetGallery.Core.Facts/NuGetGallery.Core.Facts.csproj | net472 | yes | later-wave consumers: AccountDeleter.Facts (Wave 3a), GitHubVulnerabilities2Db.Facts (Wave 5b), NuGetGallery.Facts (Wave 5b), VerifyMicrosoftPackage.Facts (Wave 3a) |
| src/NuGetGallery.Services/NuGetGallery.Services.csproj | net472;netstandard2.1 | yes | later-wave consumers: AccountDeleter (Wave 3a), GitHubVulnerabilities2Db (Wave 5b), NuGet.Services.GitHub (Wave 3a), NuGetGallery (Wave 5b), VerifyMicrosoftPackage (Wave 3a) |
| src/Catalog/NuGet.Services.Metadata.Catalog.csproj | net472;netstandard2.1 | yes | later-wave consumers: NuGet.Jobs.Catalog2AzureSearch (Wave 3d), NuGet.Services.Metadata.Catalog.Monitoring (Wave 3d), NuGet.Services.V3 (Wave 3d), Stats.AggregateCdnDownloadsInGallery (Wave 3d) |
| src/NuGet.Jobs.Common/NuGet.Jobs.Common.csproj | net472;netstandard2.1 | yes | later-wave consumers: ArchivePackages (Wave 3b), CopyAzureContainer (Wave 3b), Gallery.CredentialExpiration (Wave 3a), Gallery.Maintenance (Wave 3a), GitHubVulnerabilities2Db (Wave 5b), GitHubVulnerabilities2V3 (Wave 3a), NuGet.Jobs.Auxiliary2AzureSearch (Wave 3d), NuGet.Jobs.Catalog2Registration (Wave 3d), NuGet.Jobs.Db2AzureSearch (Wave 3d), NuGet.Jobs.GitHubIndexer (Wave 3a), NuGet.Services.DatabaseMigration (Wave 5b), NuGet.SupportRequests.Notifications (Wave 3a), Monitoring.PackageLag (Wave 3b), SnapshotAzureBlob (Wave 3b), Stats.AggregateCdnDownloadsInGallery (Wave 3d), Stats.CDNLogsSanitizer (Wave 3b), Stats.CollectAzureChinaCDNLogs (Wave 3b), Stats.CreateAzureCdnWarehouseReports (Wave 3b), Stats.PostProcessReports (Wave 3b), StatusAggregator (Wave 3b), VerifyGitHubVulnerabilities (Wave 5b) |
| tests/NuGet.Jobs.Common.Tests/NuGet.Jobs.Common.Tests.csproj | net472 | no |  |
| src/Validation.Common.Job/Validation.Common.Job.csproj | net472;netstandard2.1 | yes | later-wave consumers: AccountDeleter (Wave 3a), NuGet.Services.Revalidate (Wave 3c), NuGet.Services.V3 (Wave 3d), NuGet.Services.Validation.Orchestrator (Wave 3c), PackageHash (Wave 3c), UpdateBlobProperties (Wave 3c), Validation.PackageSigning.RevalidateCertificate (Wave 3c), Validation.PackageSigning.ValidateCertificate (Wave 3c), Validation.Symbols.Core (Wave 3c) |
| tests/Validation.Common.Job.Tests/Validation.Common.Job.Tests.csproj | net472 | no |  |
| src/Validation.PackageSigning.Core/Validation.PackageSigning.Core.csproj | net472 | yes | later-wave consumers: NuGet.Services.Revalidate (Wave 3c), NuGet.Services.Validation.Orchestrator (Wave 3c), StatusAggregator (Wave 3b), Validation.PackageSigning.RevalidateCertificate (Wave 3c), Validation.PackageSigning.ValidateCertificate (Wave 3c) |
| tests/Validation.PackageSigning.Core.Tests/Validation.PackageSigning.Core.Tests.csproj | net472 | yes | later-wave consumers: Validation.PackageSigning.ProcessSignature.Tests (Wave 3c), Validation.PackageSigning.ValidateCertificate.Tests (Wave 3c) |
| tests/Validation.PackageSigning.Helpers/Tests.ContextHelpers.csproj | net472 | yes | later-wave consumers: NuGet.Services.Revalidate.Tests (Wave 3c), NuGet.Services.Validation.Orchestrator.Tests (Wave 3c), Validation.ContentScan.Tests (Wave 3c), Validation.PackageSigning.ProcessSignature.Tests (Wave 3c), Validation.PackageSigning.RevalidateCertificate.Tests (Wave 3c), Validation.PackageSigning.ScanAndSign.Tests (Wave 3c), Validation.PackageSigning.ValidateCertificate.Tests (Wave 3c) |
| tests/TestUtil/TestUtil.csproj | net472 | yes | later-wave consumers: Monitoring.PackageLag.Tests (Wave 3b), NuGet.Services.Validation.Orchestrator.Tests (Wave 3c), Validation.PackageSigning.ProcessSignature.Tests (Wave 3c), Validation.PackageSigning.ValidateCertificate.Tests (Wave 3c), Validation.Symbols.Core.Tests (Wave 3c), Validation.Symbols.Tests (Wave 3c) |

## Wave 3a - Gallery-side jobs (ordinal 6)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGet.Services.GitHub/NuGet.Services.GitHub.csproj | net472 | yes | later-wave consumers: GitHubVulnerabilities2Db (Wave 5b) |
| src/VerifyMicrosoftPackage/VerifyMicrosoftPackage.csproj | net472 | no |  |
| tests/VerifyMicrosoftPackage.Facts/VerifyMicrosoftPackage.Facts.csproj | net472 | no |  |
| src/AccountDeleter/AccountDeleter.csproj | net472 | no |  |
| tests/AccountDeleter.Facts/AccountDeleter.Facts.csproj | net472 | no |  |
| src/GitHubVulnerabilities2v3/GitHubVulnerabilities2V3.csproj | net472 | no |  |
| tests/GitHubVulnerabilities2v3.Facts/GitHubVulnerabilities2v3.Facts.csproj | net472 | no |  |
| src/NuGet.Jobs.GitHubIndexer/NuGet.Jobs.GitHubIndexer.csproj | net472 | no |  |
| tests/NuGet.Jobs.GitHubIndexer.Tests/NuGet.Jobs.GitHubIndexer.Tests.csproj | net472 | no |  |
| src/Gallery.CredentialExpiration/Gallery.CredentialExpiration.csproj | net472 | no |  |
| tests/Tests.CredentialExpiration/Tests.CredentialExpiration.csproj | net472 | no |  |
| src/Gallery.Maintenance/Gallery.Maintenance.csproj | net472 | no |  |
| tests/Tests.Gallery.Maintenance/Tests.Gallery.Maintenance.csproj | net472 | no |  |
| src/NuGet.SupportRequests.Notifications/NuGet.SupportRequests.Notifications.csproj | net472 | no |  |

## Wave 3b - Stats, storage and monitoring jobs (ordinal 7)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/Stats.CDNLogsSanitizer/Stats.CDNLogsSanitizer.csproj | net472 | no |  |
| tests/Tests.Stats.CDNLogsSanitizer/Tests.Stats.CDNLogsSanitizer.csproj | net472 | no |  |
| src/Stats.CollectAzureChinaCDNLogs/Stats.CollectAzureChinaCDNLogs.csproj | net472 | no |  |
| tests/Tests.Stats.CollectAzureChinaCDNLogs/Tests.Stats.CollectAzureChinaCDNLogs.csproj | net472 | no |  |
| src/Stats.CreateAzureCdnWarehouseReports/Stats.CreateAzureCdnWarehouseReports.csproj | net472 | no |  |
| src/Stats.PostProcessReports/Stats.PostProcessReports.csproj | net472 | no |  |
| tests/Stats.PostProcessReports.Tests/Stats.PostProcessReports.Tests.csproj | net472 | no |  |
| src/ArchivePackages/ArchivePackages.csproj | net472 | no |  |
| src/CopyAzureContainer/CopyAzureContainer.csproj | net472 | no |  |
| src/SnapshotAzureBlob/SnapshotAzureBlob.csproj | net472 | no |  |
| src/PackageLagMonitor/Monitoring.PackageLag.csproj | net472 | no |  |
| tests/Monitoring.PackageLag.Tests/Monitoring.PackageLag.Tests.csproj | net472 | no |  |
| src/StatusAggregator/StatusAggregator.csproj | net472 | no |  |
| tests/StatusAggregator.Tests/StatusAggregator.Tests.csproj | net472 | no |  |

## Wave 3c - validation pipeline (ordinal 8)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/PackageHash/PackageHash.csproj | net472 | no |  |
| src/UpdateBlobProperties/UpdateBlobProperties.csproj | net472 | no |  |
| src/Validation.Symbols.Core/Validation.Symbols.Core.csproj | net472 | no |  |
| tests/Validation.Symbols.Core.Tests/Validation.Symbols.Core.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Revalidate/NuGet.Services.Revalidate.csproj | net472 | no |  |
| tests/NuGet.Services.Revalidate.Tests/NuGet.Services.Revalidate.Tests.csproj | net472 | no |  |
| src/NuGet.Services.Validation.Orchestrator/NuGet.Services.Validation.Orchestrator.csproj | net472 | no |  |
| tests/NuGet.Services.Validation.Orchestrator.Tests/NuGet.Services.Validation.Orchestrator.Tests.csproj | net472 | no |  |
| src/Validation.PackageSigning.RevalidateCertificate/Validation.PackageSigning.RevalidateCertificate.csproj | net472 | no |  |
| tests/Validation.PackageSigning.RevalidateCertificate.Tests/Validation.PackageSigning.RevalidateCertificate.Tests.csproj | net472 | no |  |
| src/Validation.PackageSigning.ValidateCertificate/Validation.PackageSigning.ValidateCertificate.csproj | net472 | no |  |
| tests/Validation.PackageSigning.ValidateCertificate.Tests/Validation.PackageSigning.ValidateCertificate.Tests.csproj | net472 | no |  |
| src/Validation.PackageSigning.ProcessSignature/Validation.PackageSigning.ProcessSignature.csproj | net472 | no |  |
| tests/Validation.PackageSigning.ProcessSignature.Tests/Validation.PackageSigning.ProcessSignature.Tests.csproj | net472 | no |  |
| src/Validation.Symbols/Validation.Symbols.Job.csproj | net472 | no |  |
| tests/Validation.Symbols.Tests/Validation.Symbols.Tests.csproj | net472 | no |  |
| tests/Validation.ContentScan.tests/Validation.ContentScan.Tests.csproj | net472 | no |  |
| tests/Validation.PackageSigning.ScanAndSign.Tests/Validation.PackageSigning.ScanAndSign.Tests.csproj | net472 | no |  |
| src/SplitLargeFiles/SplitLargeFiles.csproj | net472 | no |  |
| tests/SplitLargeFiles.Tests/SplitLargeFiles.Tests.csproj | net472 | no |  |

## Wave 3d - catalog and search ingestion jobs (incl. AzureSearch library) (ordinal 9)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGet.Services.Metadata.Catalog.Monitoring/NuGet.Services.Metadata.Catalog.Monitoring.csproj | net472 | no |  |
| tests/CatalogMetadataTests/CatalogMetadataTests.csproj | net472 | no |  |
| src/NuGet.Services.V3/NuGet.Services.V3.csproj | net472;netstandard2.1 | no |  |
| tests/NuGet.Services.V3.Tests/NuGet.Services.V3.Tests.csproj | net472 | no |  |
| src/NuGet.Services.AzureSearch/NuGet.Services.AzureSearch.csproj | net472;netstandard2.1 | yes | later-wave consumers: Microsoft.PackageManagement.Search.Web (Wave 4) |
| tests/NuGet.Services.AzureSearch.Tests/NuGet.Services.AzureSearch.Tests.csproj | net472 | no |  |
| src/NuGet.Jobs.Catalog2Registration/NuGet.Jobs.Catalog2Registration.csproj | net472 | no | Aspire resource of AppHost |
| tests/NuGet.Jobs.Catalog2Registration.Tests/NuGet.Jobs.Catalog2Registration.Tests.csproj | net472 | no |  |
| src/Ng/Ng.csproj | net472 | no | Aspire resource of AppHost |
| tests/NgTests/NgTests.csproj | net472 | no |  |
| tests/CatalogTests/CatalogTests.csproj | net472 | no |  |
| src/NuGet.Jobs.Catalog2AzureSearch/NuGet.Jobs.Catalog2AzureSearch.csproj | net472 | no | Aspire resource of AppHost |
| src/NuGet.Jobs.Db2AzureSearch/NuGet.Jobs.Db2AzureSearch.csproj | net472 | no | Aspire resource of AppHost |
| src/NuGet.Jobs.Auxiliary2AzureSearch/NuGet.Jobs.Auxiliary2AzureSearch.csproj | net472 | no | Aspire resource of AppHost |
| src/Stats.AggregateCdnDownloadsInGallery/Stats.AggregateCdnDownloadsInGallery.csproj | net472 | no |  |
| tests/Tests.Stats.AggregateCdnDownloadsInGallery/Tests.Stats.AggregateCdnDownloadsInGallery.csproj | net472 | no |  |

## Wave 4 - search service (ordinal 10)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/Microsoft.PackageManagement.Search.Web/Microsoft.PackageManagement.Search.Web.csproj | net6.0 | no |  |
| src/NuGet.Services.SearchService.Core/NuGet.Services.SearchService.Core.csproj | net8.0 | no | Aspire resource of AppHost |
| tests/NuGet.Services.SearchService.Core.Tests/NuGet.Services.SearchService.Core.Tests.csproj | net8.0 | no |  |
| tests/BasicSearchTests.FunctionalTests.Core/BasicSearchTests.FunctionalTests.Core.csproj | net472 | no |  |
| tests/NuGet.Services.AzureSearch.FunctionalTests/NuGet.Services.AzureSearch.FunctionalTests.csproj | net472 | no |  |

## Wave 5a - NuGetCDNRedirect port (ordinal 11)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGetCDNRedirect/NuGetCDNRedirect.csproj | v4.7.2 | no |  |

## Wave 5b - NuGetGallery host, Gallery tools and Aspire AppHost (ordinal 12)

| Project | TFM today | Transitional | Notes |
|---|---|---|---|
| src/NuGetGallery/NuGetGallery.csproj | v4.7.2 | no |  |
| tests/NuGetGallery.Facts/NuGetGallery.Facts.csproj | net472 | no |  |
| src/NuGet.Services.Owin/NuGet.Services.Owin.csproj | net472 | no |  |
| tests/NuGet.Services.Owin.Tests/NuGet.Services.Owin.Tests.csproj | net472 | no |  |
| src/GalleryTools/GalleryTools.csproj | net472 | no |  |
| src/DatabaseMigrationTools/DatabaseMigrationTools.csproj | net472 | no |  |
| src/NuGet.Services.DatabaseMigration/NuGet.Services.DatabaseMigration.csproj | net472 | no |  |
| tests/NuGet.Services.DatabaseMigration.Facts/NuGet.Services.DatabaseMigration.Facts.csproj | net472 | no |  |
| src/GitHubVulnerabilities2Db/GitHubVulnerabilities2Db.csproj | net472 | no |  |
| tests/GitHubVulnerabilities2Db.Facts/GitHubVulnerabilities2Db.Facts.csproj | net472 | no |  |
| src/VerifyGitHubVulnerabilities/VerifyGitHubVulnerabilities.csproj | net472 | no |  |
| src/NuGetGallery.AppHost/NuGetGallery.AppHost.csproj | net10.0 | no |  |
| tests/NuGetGallery.FunctionalTests/NuGetGallery.FunctionalTests.csproj | net10.0 | no |  |
| tests/NuGetGallery.FunctionalTests.Core/NuGetGallery.FunctionalTests.Core.csproj | net10.0 | no |  |

