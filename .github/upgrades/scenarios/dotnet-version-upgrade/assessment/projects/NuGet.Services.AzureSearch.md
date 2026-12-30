# src\NuGet.Services.AzureSearch\NuGet.Services.AzureSearch.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 1
- **Dependants**: 6
- **Number of Files**: 0
- **Number of Files with Incidents**: 13
- **Lines of Code**: 0
- **Estimated LOC to modify**: 76+ (at least 0.0% of the project)

## Related Projects

**Depends on (1)** — projects this one references:

- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\NuGet.Services.V3\NuGet.Services.V3.csproj](../projects/NuGet.Services.V3.md)

**Depended on by (6)** — projects that reference this one:

- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\Microsoft.PackageManagement.Search.Web\Microsoft.PackageManagement.Search.Web.csproj](../projects/Microsoft.PackageManagement.Search.Web.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\NuGet.Jobs.Auxiliary2AzureSearch\NuGet.Jobs.Auxiliary2AzureSearch.csproj](../projects/NuGet.Jobs.Auxiliary2AzureSearch.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\NuGet.Jobs.Catalog2AzureSearch\NuGet.Jobs.Catalog2AzureSearch.csproj](../projects/NuGet.Jobs.Catalog2AzureSearch.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\NuGet.Jobs.Db2AzureSearch\NuGet.Jobs.Db2AzureSearch.csproj](../projects/NuGet.Jobs.Db2AzureSearch.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\Stats.AggregateCdnDownloadsInGallery\Stats.AggregateCdnDownloadsInGallery.csproj](../projects/Stats.AggregateCdnDownloadsInGallery.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\tests\NuGet.Services.AzureSearch.Tests\NuGet.Services.AzureSearch.Tests.csproj](../projects/NuGet.Services.AzureSearch.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 34 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 42 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 16471 |  |
| ***Total APIs Analyzed*** | ***16547*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Azure.Search.Documents | 11.4.0-beta.6 | 11.7.0 | 🟡 Potential | NuGet package prerelease has a stable release. A newer major version, 12.1.0, is also available and may have breaking changes. |
| System.Text.Encodings.Web | 8.0.0 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Text.RegularExpressions | 4.3.1 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

