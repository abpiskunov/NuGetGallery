# Azure migration assessment: NuGetGallery scan partition

Base commit `8415738427c9768a275e8e32c9c583fd08c668fe`. Target `Any`. Structural evidence only (solution membership), not evaluated MSBuild.

Union of `src\` projects in `NuGetGallery.sln` and `NuGet.Jobs.sln`, deduplicated by path: **76**. Tests excluded. Not in either solution, therefore excluded: `NuGet.Services.Build`, `NuGetGallery.AppHost`, `NuGetGallery.AppHost.Config`, `NuGetGallery.AppHost.Tools`.

Each project is owned by exactly one scan. Shared libraries are owned by scan 1; later scans only reference them.

## Scan 1: Gallery web + shared libraries (31)
NuGetGallery, NuGetGallery.Services, NuGetGallery.Core, AccountDeleter, DatabaseMigrationTools, GalleryTools, GitHubVulnerabilities2Db, GitHubVulnerabilities2v3 (GitHubVulnerabilities2V3.csproj), VerifyGitHubVulnerabilities, VerifyMicrosoftPackage, NuGet.Jobs.Common, Validation.Common.Job, and NuGet.Services.{CatalogValidation, Configuration, Contracts, Cursor, DatabaseMigration, Entities, FeatureFlags, Github (NuGet.Services.GitHub.csproj), KeyVault, Licenses, Logging, Messaging, Messaging.Email, Owin, ServiceBus, Sql, Storage, Validation, Validation.Issues}.

## Scan 2: V3 / search / catalog (14)
Catalog (NuGet.Services.Metadata.Catalog), Ng, Microsoft.PackageManagement.Search.Web, NuGet.Jobs.{Auxiliary2AzureSearch, Catalog2AzureSearch, Catalog2Registration, Db2AzureSearch, GitHubIndexer}, NuGet.Protocol.Catalog, NuGet.Services.{AzureSearch, SearchService.Core, V3, Metadata.Catalog.Monitoring}, NuGetCDNRedirect.

## Scan 3: Validation jobs (10)
NuGet.Services.{Revalidate, Validation.Orchestrator}, Validation.ContentScan.Core, Validation.PackageSigning.{Core, ProcessSignature, RevalidateCertificate, ValidateCertificate}, Validation.ScanAndSign.Core, Validation.Symbols.Core, Validation.Symbols (Validation.Symbols.Job.csproj).

## Scan 4: Stats / maintenance / monitoring / tools (21)
ArchivePackages, CopyAzureContainer, Gallery.CredentialExpiration, Gallery.Maintenance, PackageHash, PackageLagMonitor (Monitoring.PackageLag.csproj), SnapshotAzureBlob, SplitLargeFiles, StatusAggregator, UpdateBlobProperties, NuGet.SupportRequests.Notifications, NuGet.Services.{Incidents, Status, Status.Table, Testing.Entities}, Stats.{AggregateCdnDownloadsInGallery, AzureCdnLogs.Common, CDNLogsSanitizer, CollectAzureChinaCDNLogs, CreateAzureCdnWarehouseReports, PostProcessReports}.

31 + 14 + 10 + 21 = 76. The synthesis task must confirm all 76 are published or explicitly marked missing.

## Prior documents
Earlier tasks left notes under `by-task/` (WebJob packaging, cutover/rollback runbook, job guard) and a dotnet-version-upgrade assessment. They are context, not assessment results for this target and revision.
