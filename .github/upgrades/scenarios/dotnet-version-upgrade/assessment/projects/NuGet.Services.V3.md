# src\NuGet.Services.V3\NuGet.Services.V3.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 2
- **Dependants**: 3
- **Number of Files**: 0
- **Number of Files with Incidents**: 3
- **Lines of Code**: 0
- **Estimated LOC to modify**: 10+ (at least 0.0% of the project)

## Related Projects

**Depends on (2)** — projects this one references:

- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\Catalog\NuGet.Services.Metadata.Catalog.csproj](../projects/NuGet.Services.Metadata.Catalog.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\Validation.Common.Job\Validation.Common.Job.csproj](../projects/Validation.Common.Job.md)

**Depended on by (3)** — projects that reference this one:

- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\NuGet.Jobs.Catalog2Registration\NuGet.Jobs.Catalog2Registration.csproj](../projects/NuGet.Jobs.Catalog2Registration.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\src\NuGet.Services.AzureSearch\NuGet.Services.AzureSearch.csproj](../projects/NuGet.Services.AzureSearch.md)
- [Q:\\.copilot_work\studio-tracks\sb\k\42ctm3gdn614\abpiskunov-NuGetGallery\tests\NuGet.Services.V3.Tests\NuGet.Services.V3.Tests.csproj](../projects/NuGet.Services.V3.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 0 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 10 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 1436 |  |
| ***Total APIs Analyzed*** | ***1446*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| System.Net.Http | 4.3.4 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| System.Text.RegularExpressions | 4.3.1 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

