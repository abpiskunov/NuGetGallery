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
- **Number of Files with Incidents**: 49
- **Lines of Code**: 0
- **Estimated LOC to modify**: 474+ (at least 0.0% of the project)

## Related Projects

**Depends on (3)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Logging\NuGet.Services.Logging.csproj](../projects/NuGet.Services.Logging.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGetGallery.Core\NuGetGallery.Core.csproj](../projects/NuGetGallery.Core.md)

**Depended on by (5)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\AccountDeleter\AccountDeleter.csproj](../projects/AccountDeleter.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2Db\GitHubVulnerabilities2Db.csproj](../projects/GitHubVulnerabilities2Db.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Github\NuGet.Services.GitHub.csproj](../projects/NuGet.Services.GitHub.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\VerifyMicrosoftPackage\VerifyMicrosoftPackage.csproj](../projects/VerifyMicrosoftPackage.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 90 | High - Require code changes |
| 🟡 Source Incompatible | 263 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 121 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 25634 |  |
| ***Total APIs Analyzed*** | ***26108*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.AspNet.Mvc | 5.2.9 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNetCore.Cryptography.KeyDerivation | 8.0.10 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Bcl.Memory | 9.0.14 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Identity.Web | 3.8.2 | 3.16.0 | 🔴 Mandatory | NuGet package is incompatible. Lowest version with no known vulnerabilities; the newest version is 4.18.0. |
| Microsoft.Identity.Web | 3.8.2 | 3.16.0 | 🔵 Optional | NuGet package contains security vulnerability. Lowest version with no known vulnerabilities; the newest version is 4.18.0. |
| Microsoft.Owin | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.Owin.Host.SystemWeb | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.Owin.Security | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.Owin.Security.Cookies | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.Owin.Security.MicrosoftAccount | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.Owin.Security.OpenIdConnect | 4.2.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| NuGet.StrongName.WebBackgrounder | 0.2.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| System.Runtime | 4.3.1 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Legacy Configuration System | 22 | 4.6% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |
| IdentityModel & Claims-based Security | 2 | 0.4% | Windows Identity Foundation (WIF), SAML, and claims-based authentication APIs that have been replaced by modern identity libraries. WIF was the original identity framework for .NET Framework. Migrate to Microsoft.IdentityModel.* packages (modern identity stack). |
| Legacy Cryptography | 7 | 1.5% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |
| ASP.NET Framework (System.Web) | 292 | 61.6% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |

