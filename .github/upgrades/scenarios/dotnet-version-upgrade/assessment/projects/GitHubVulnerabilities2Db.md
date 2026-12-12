# src\GitHubVulnerabilities2Db\GitHubVulnerabilities2Db.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** DotNetCoreApp
- **Dependencies**: 4
- **Dependants**: 3
- **Number of Files**: 10
- **Number of Files with Incidents**: 3
- **Lines of Code**: 1302
- **Estimated LOC to modify**: 6+ (at least 0.5% of the project)

## Related Projects

**Depends on (4)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Jobs.Common\NuGet.Jobs.Common.csproj](../projects/NuGet.Jobs.Common.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Cursor\NuGet.Services.Cursor.csproj](../projects/NuGet.Services.Cursor.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Github\NuGet.Services.GitHub.csproj](../projects/NuGet.Services.GitHub.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGetGallery.Services\NuGetGallery.Services.csproj](../projects/NuGetGallery.Services.md)

**Depended on by (3)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\GalleryTools\GalleryTools.csproj](../projects/GalleryTools.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\VerifyGitHubVulnerabilities\VerifyGitHubVulnerabilities.csproj](../projects/VerifyGitHubVulnerabilities.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\GitHubVulnerabilities2Db.Facts\GitHubVulnerabilities2Db.Facts.csproj](../projects/GitHubVulnerabilities2Db.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 3 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 3 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 1400 |  |
| ***Total APIs Analyzed*** | ***1406*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| ASP.NET Framework (System.Web) | 2 | 33.3% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |

