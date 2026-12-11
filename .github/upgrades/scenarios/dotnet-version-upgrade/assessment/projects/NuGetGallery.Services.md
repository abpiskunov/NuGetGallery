# src\NuGetGallery.Services\NuGetGallery.Services.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 3
- **Dependants**: 5
- **Number of Files**: 0
- **Number of Files with Incidents**: 21
- **Lines of Code**: 0
- **Estimated LOC to modify**: 146+ (at least 0.0% of the project)

## Related Projects

**Depends on (3)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\NuGet.Services.Logging\NuGet.Services.Logging.csproj](../projects/NuGet.Services.Logging.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\NuGetGallery.Core\NuGetGallery.Core.csproj](../projects/NuGetGallery.Core.md)

**Depended on by (5)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\AccountDeleter\AccountDeleter.csproj](../projects/AccountDeleter.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2Db\GitHubVulnerabilities2Db.csproj](../projects/GitHubVulnerabilities2Db.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\NuGet.Services.Github\NuGet.Services.GitHub.csproj](../projects/NuGet.Services.GitHub.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\VerifyMicrosoftPackage\VerifyMicrosoftPackage.csproj](../projects/VerifyMicrosoftPackage.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 6 | High - Require code changes |
| 🟡 Source Incompatible | 28 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 112 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 17015 |  |
| ***Total APIs Analyzed*** | ***17161*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Bcl.Memory | 9.0.14 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Identity.Web | 3.8.2 | 3.16.0 | 🔵 Optional | NuGet package contains security vulnerability. Lowest version with no known vulnerabilities; the newest version is 4.18.0. |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| ASP.NET Framework (System.Web) | 6 | 4.1% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |
| Legacy Configuration System | 19 | 13.0% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |
| Legacy Cryptography | 7 | 4.8% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |

