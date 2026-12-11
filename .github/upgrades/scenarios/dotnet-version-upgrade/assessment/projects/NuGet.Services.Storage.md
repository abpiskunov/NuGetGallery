# src\NuGet.Services.Storage\NuGet.Services.Storage.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 0
- **Dependants**: 11
- **Number of Files**: 0
- **Number of Files with Incidents**: 17
- **Lines of Code**: 0
- **Estimated LOC to modify**: 196+ (at least 0.0% of the project)

## Related Projects

**Depended on by (11)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Catalog\NuGet.Services.Metadata.Catalog.csproj](../projects/NuGet.Services.Metadata.Catalog.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Gallery.CredentialExpiration\Gallery.CredentialExpiration.csproj](../projects/Gallery.CredentialExpiration.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Ng\Ng.csproj](../projects/Ng.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Jobs.Common\NuGet.Jobs.Common.csproj](../projects/NuGet.Jobs.Common.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Cursor\NuGet.Services.Cursor.csproj](../projects/NuGet.Services.Cursor.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Metadata.Catalog.Monitoring\NuGet.Services.Metadata.Catalog.Monitoring.csproj](../projects/NuGet.Services.Metadata.Catalog.Monitoring.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Stats.AzureCdnLogs.Common\Stats.AzureCdnLogs.Common.csproj](../projects/Stats.AzureCdnLogs.Common.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Stats.PostProcessReports\Stats.PostProcessReports.csproj](../projects/Stats.PostProcessReports.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.Common.Job\Validation.Common.Job.csproj](../projects/Validation.Common.Job.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGet.Services.Cursor.Tests\NuGet.Services.Cursor.Tests.csproj](../projects/NuGet.Services.Cursor.Tests.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGet.Services.Storage.Tests\NuGet.Services.Storage.Tests.csproj](../projects/NuGet.Services.Storage.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 6 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 190 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 2406 |  |
| ***Total APIs Analyzed*** | ***2602*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Extensions.Logging.Abstractions | 8.0.3 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Newtonsoft.Json | 13.0.3 | 13.0.4 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

