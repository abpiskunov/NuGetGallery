# src\NuGet.Services.KeyVault\NuGet.Services.KeyVault.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.0
- **Proposed Target Framework:** net472;netstandard2.0;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 0
- **Dependants**: 8
- **Number of Files**: 0
- **Number of Files with Incidents**: 2
- **Lines of Code**: 0
- **Estimated LOC to modify**: 4+ (at least 0.0% of the project)

## Related Projects

**Depended on by (8)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Sql\NuGet.Services.Sql.csproj](../projects/NuGet.Services.Sql.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\SplitLargeFiles\SplitLargeFiles.csproj](../projects/SplitLargeFiles.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\NuGet.Services.Configuration.Tests\NuGet.Services.Configuration.Tests.csproj](../projects/NuGet.Services.Configuration.Tests.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\NuGet.Services.KeyVault.Tests\NuGet.Services.KeyVault.Tests.csproj](../projects/NuGet.Services.KeyVault.Tests.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\NuGet.Services.Sql.Tests\NuGet.Services.Sql.Tests.csproj](../projects/NuGet.Services.Sql.Tests.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tools\AzureSqlConnectionTest\AzureSqlConnectionTest.csproj](../projects/AzureSqlConnectionTest.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 0 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 4 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 1298 |  |
| ***Total APIs Analyzed*** | ***1302*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Extensions.Logging.Abstractions | 8.0.3 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Newtonsoft.Json | 13.0.3 | 13.0.4 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

