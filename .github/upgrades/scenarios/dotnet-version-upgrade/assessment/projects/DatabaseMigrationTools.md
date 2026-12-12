# src\DatabaseMigrationTools\DatabaseMigrationTools.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** DotNetCoreApp
- **Dependencies**: 4
- **Dependants**: 1
- **Number of Files**: 6
- **Number of Files with Incidents**: 5
- **Lines of Code**: 205
- **Estimated LOC to modify**: 40+ (at least 19.5% of the project)

## Related Projects

**Depends on (4)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.CatalogValidation\NuGet.Services.CatalogValidation.csproj](../projects/NuGet.Services.CatalogValidation.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.DatabaseMigration\NuGet.Services.DatabaseMigration.csproj](../projects/NuGet.Services.DatabaseMigration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Validation\NuGet.Services.Validation.csproj](../projects/NuGet.Services.Validation.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)

**Depended on by (1)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\tests\NuGet.Services.DatabaseMigration.Facts\NuGet.Services.DatabaseMigration.Facts.csproj](../projects/NuGet.Services.DatabaseMigration.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 40 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 0 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 437 |  |
| ***Total APIs Analyzed*** | ***477*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| EntityFramework | 6.5.1 | 6.5.2 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

