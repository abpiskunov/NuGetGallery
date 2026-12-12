# src\NuGet.Services.Incidents\NuGet.Services.Incidents.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.0
- **Proposed Target Framework:** net472;netstandard2.0;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 0
- **Dependants**: 1
- **Number of Files**: 0
- **Number of Files with Incidents**: 4
- **Lines of Code**: 0
- **Estimated LOC to modify**: 15+ (at least 0.0% of the project)

## Related Projects

**Depended on by (1)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\StatusAggregator\StatusAggregator.csproj](../projects/StatusAggregator.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 1 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 14 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 500 |  |
| ***Total APIs Analyzed*** | ***515*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Newtonsoft.Json | 13.0.3 | 13.0.4 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

