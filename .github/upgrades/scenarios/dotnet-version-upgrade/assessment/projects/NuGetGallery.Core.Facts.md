# tests\NuGetGallery.Core.Facts\NuGetGallery.Core.Facts.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 1
- **Dependants**: 4
- **Number of Files**: 79
- **Number of Files with Incidents**: 9
- **Lines of Code**: 14987
- **Estimated LOC to modify**: 99+ (at least 0.7% of the project)

## Related Projects

**Depends on (1)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGetGallery.Core\NuGetGallery.Core.csproj](../projects/NuGetGallery.Core.md)

**Depended on by (4)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\AccountDeleter.Facts\AccountDeleter.Facts.csproj](../projects/AccountDeleter.Facts.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\GitHubVulnerabilities2Db.Facts\GitHubVulnerabilities2Db.Facts.csproj](../projects/GitHubVulnerabilities2Db.Facts.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGetGallery.Facts\NuGetGallery.Facts.csproj](../projects/NuGetGallery.Facts.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\VerifyMicrosoftPackage.Facts\VerifyMicrosoftPackage.Facts.csproj](../projects/VerifyMicrosoftPackage.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 73 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 26 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 10105 |  |
| ***Total APIs Analyzed*** | ***10204*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| ASP.NET Framework (System.Web) | 71 | 71.7% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |

