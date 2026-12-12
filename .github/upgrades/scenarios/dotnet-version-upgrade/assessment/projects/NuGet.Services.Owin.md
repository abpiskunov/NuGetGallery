# src\NuGet.Services.Owin\NuGet.Services.Owin.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 0
- **Dependants**: 2
- **Number of Files**: 2
- **Number of Files with Incidents**: 2
- **Lines of Code**: 96
- **Estimated LOC to modify**: 4+ (at least 4.2% of the project)

## Related Projects

**Depended on by (2)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\NuGet.Services.Owin.Tests\NuGet.Services.Owin.Tests.csproj](../projects/NuGet.Services.Owin.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 0 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 4 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 535 |  |
| ***Total APIs Analyzed*** | ***539*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Owin | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

