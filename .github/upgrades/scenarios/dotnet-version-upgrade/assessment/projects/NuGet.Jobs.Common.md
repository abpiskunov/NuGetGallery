# src\NuGet.Jobs.Common\NuGet.Jobs.Common.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 7
- **Dependants**: 23
- **Number of Files**: 0
- **Number of Files with Incidents**: 10
- **Lines of Code**: 0
- **Estimated LOC to modify**: 48+ (at least 0.0% of the project)

## Related Projects

**Depends on (7)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.FeatureFlags\NuGet.Services.FeatureFlags.csproj](../projects/NuGet.Services.FeatureFlags.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Logging\NuGet.Services.Logging.csproj](../projects/NuGet.Services.Logging.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Messaging.Email\NuGet.Services.Messaging.Email.csproj](../projects/NuGet.Services.Messaging.Email.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Sql\NuGet.Services.Sql.csproj](../projects/NuGet.Services.Sql.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Storage\NuGet.Services.Storage.csproj](../projects/NuGet.Services.Storage.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGetGallery.Core\NuGetGallery.Core.csproj](../projects/NuGetGallery.Core.md)

**Depended on by (23)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\ArchivePackages\ArchivePackages.csproj](../projects/ArchivePackages.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\CopyAzureContainer\CopyAzureContainer.csproj](../projects/CopyAzureContainer.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Gallery.CredentialExpiration\Gallery.CredentialExpiration.csproj](../projects/Gallery.CredentialExpiration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Gallery.Maintenance\Gallery.Maintenance.csproj](../projects/Gallery.Maintenance.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2Db\GitHubVulnerabilities2Db.csproj](../projects/GitHubVulnerabilities2Db.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2v3\GitHubVulnerabilities2V3.csproj](../projects/GitHubVulnerabilities2V3.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Jobs.Auxiliary2AzureSearch\NuGet.Jobs.Auxiliary2AzureSearch.csproj](../projects/NuGet.Jobs.Auxiliary2AzureSearch.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Jobs.Catalog2Registration\NuGet.Jobs.Catalog2Registration.csproj](../projects/NuGet.Jobs.Catalog2Registration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Jobs.Db2AzureSearch\NuGet.Jobs.Db2AzureSearch.csproj](../projects/NuGet.Jobs.Db2AzureSearch.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Jobs.GitHubIndexer\NuGet.Jobs.GitHubIndexer.csproj](../projects/NuGet.Jobs.GitHubIndexer.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.DatabaseMigration\NuGet.Services.DatabaseMigration.csproj](../projects/NuGet.Services.DatabaseMigration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.SupportRequests.Notifications\NuGet.SupportRequests.Notifications.csproj](../projects/NuGet.SupportRequests.Notifications.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\PackageLagMonitor\Monitoring.PackageLag.csproj](../projects/Monitoring.PackageLag.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\SnapshotAzureBlob\SnapshotAzureBlob.csproj](../projects/SnapshotAzureBlob.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Stats.AggregateCdnDownloadsInGallery\Stats.AggregateCdnDownloadsInGallery.csproj](../projects/Stats.AggregateCdnDownloadsInGallery.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Stats.CDNLogsSanitizer\Stats.CDNLogsSanitizer.csproj](../projects/Stats.CDNLogsSanitizer.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Stats.CollectAzureChinaCDNLogs\Stats.CollectAzureChinaCDNLogs.csproj](../projects/Stats.CollectAzureChinaCDNLogs.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Stats.CreateAzureCdnWarehouseReports\Stats.CreateAzureCdnWarehouseReports.csproj](../projects/Stats.CreateAzureCdnWarehouseReports.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Stats.PostProcessReports\Stats.PostProcessReports.csproj](../projects/Stats.PostProcessReports.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\StatusAggregator\StatusAggregator.csproj](../projects/StatusAggregator.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Validation.Common.Job\Validation.Common.Job.csproj](../projects/Validation.Common.Job.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\VerifyGitHubVulnerabilities\VerifyGitHubVulnerabilities.csproj](../projects/VerifyGitHubVulnerabilities.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\tests\NuGet.Jobs.Common.Tests\NuGet.Jobs.Common.Tests.csproj](../projects/NuGet.Jobs.Common.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 9 | High - Require code changes |
| 🟡 Source Incompatible | 31 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 8 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 2632 |  |
| ***Total APIs Analyzed*** | ***2680*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Extensions.DependencyInjection | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Options.ConfigurationExtensions | 8.0.0 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

