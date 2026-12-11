# src\Catalog\NuGet.Services.Metadata.Catalog.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 6
- **Dependants**: 4
- **Number of Files**: 6
- **Number of Files with Incidents**: 79
- **Lines of Code**: 36
- **Estimated LOC to modify**: 767+ (at least 2130.6% of the project)

## Related Projects

**Depends on (6)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Protocol.Catalog\NuGet.Protocol.Catalog.csproj](../projects/NuGet.Protocol.Catalog.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Services.Logging\NuGet.Services.Logging.csproj](../projects/NuGet.Services.Logging.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Services.Sql\NuGet.Services.Sql.csproj](../projects/NuGet.Services.Sql.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Services.Storage\NuGet.Services.Storage.csproj](../projects/NuGet.Services.Storage.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGetGallery.Core\NuGetGallery.Core.csproj](../projects/NuGetGallery.Core.md)

**Depended on by (4)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Jobs.Catalog2AzureSearch\NuGet.Jobs.Catalog2AzureSearch.csproj](../projects/NuGet.Jobs.Catalog2AzureSearch.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Services.Metadata.Catalog.Monitoring\NuGet.Services.Metadata.Catalog.Monitoring.csproj](../projects/NuGet.Services.Metadata.Catalog.Monitoring.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\NuGet.Services.V3\NuGet.Services.V3.csproj](../projects/NuGet.Services.V3.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\bzjfg4kg6h05\abpiskunov-NuGetGallery\src\Stats.AggregateCdnDownloadsInGallery\Stats.AggregateCdnDownloadsInGallery.csproj](../projects/Stats.AggregateCdnDownloadsInGallery.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 25 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 742 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 7623 |  |
| ***Total APIs Analyzed*** | ***8390*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Legacy Cryptography | 2 | 0.3% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |

