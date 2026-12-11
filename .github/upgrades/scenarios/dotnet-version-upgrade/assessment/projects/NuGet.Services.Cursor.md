# src\NuGet.Services.Cursor\NuGet.Services.Cursor.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 1
- **Dependants**: 6
- **Number of Files**: 6
- **Number of Files with Incidents**: 3
- **Lines of Code**: 188
- **Estimated LOC to modify**: 14+ (at least 7.4% of the project)

## Related Projects

**Depends on (1)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Storage\NuGet.Services.Storage.csproj](../projects/NuGet.Services.Storage.md)

**Depended on by (6)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2Db\GitHubVulnerabilities2Db.csproj](../projects/GitHubVulnerabilities2Db.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2v3\GitHubVulnerabilities2V3.csproj](../projects/GitHubVulnerabilities2V3.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Github\NuGet.Services.GitHub.csproj](../projects/NuGet.Services.GitHub.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\PackageHash\PackageHash.csproj](../projects/PackageHash.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\UpdateBlobProperties\UpdateBlobProperties.csproj](../projects/UpdateBlobProperties.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGet.Services.Cursor.Tests\NuGet.Services.Cursor.Tests.csproj](../projects/NuGet.Services.Cursor.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 0 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 14 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 541 |  |
| ***Total APIs Analyzed*** | ***555*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

