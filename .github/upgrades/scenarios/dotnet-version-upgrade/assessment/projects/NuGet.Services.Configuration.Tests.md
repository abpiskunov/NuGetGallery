# tests\NuGet.Services.Configuration.Tests\NuGet.Services.Configuration.Tests.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 2
- **Dependants**: 0
- **Number of Files**: 15
- **Number of Files with Incidents**: 3
- **Lines of Code**: 2429
- **Estimated LOC to modify**: 4+ (at least 0.2% of the project)

## Related Projects

**Depends on (2)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.KeyVault\NuGet.Services.KeyVault.csproj](../projects/NuGet.Services.KeyVault.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 4 | High - Require code changes |
| 🟡 Source Incompatible | 0 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 0 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 3203 |  |
| ***Total APIs Analyzed*** | ***3207*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Extensions.DependencyInjection | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Options.ConfigurationExtensions | 8.0.0 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| AppDomain APIs | 1 | 25.0% | AppDomain-related APIs that are unsupported in .NET Core due to architectural changes. AppDomains were used for isolation but have been replaced by AssemblyLoadContext API for loading assemblies. Most AppDomain scenarios are not supported; redesign application isolation approach. |

