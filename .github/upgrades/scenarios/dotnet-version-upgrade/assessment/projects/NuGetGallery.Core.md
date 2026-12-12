# src\NuGetGallery.Core\NuGetGallery.Core.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 5
- **Dependants**: 7
- **Number of Files**: 1
- **Number of Files with Incidents**: 20
- **Lines of Code**: 0
- **Estimated LOC to modify**: 174+ (at least 0.0% of the project)

## Related Projects

**Depends on (5)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Entities\NuGet.Services.Entities.csproj](../projects/NuGet.Services.Entities.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.FeatureFlags\NuGet.Services.FeatureFlags.csproj](../projects/NuGet.Services.FeatureFlags.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Messaging.Email\NuGet.Services.Messaging.Email.csproj](../projects/NuGet.Services.Messaging.Email.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Validation.Issues\NuGet.Services.Validation.Issues.csproj](../projects/NuGet.Services.Validation.Issues.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Validation\NuGet.Services.Validation.csproj](../projects/NuGet.Services.Validation.md)

**Depended on by (7)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Catalog\NuGet.Services.Metadata.Catalog.csproj](../projects/NuGet.Services.Metadata.Catalog.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Gallery.CredentialExpiration\Gallery.CredentialExpiration.csproj](../projects/Gallery.CredentialExpiration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2v3\GitHubVulnerabilities2V3.csproj](../projects/GitHubVulnerabilities2V3.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Jobs.Common\NuGet.Jobs.Common.csproj](../projects/NuGet.Jobs.Common.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGetGallery.Services\NuGetGallery.Services.csproj](../projects/NuGetGallery.Services.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\tests\NuGetGallery.Core.Facts\NuGetGallery.Core.Facts.csproj](../projects/NuGetGallery.Core.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 67 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 107 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 13102 |  |
| ***Total APIs Analyzed*** | ***13276*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| EntityFramework | 6.5.1 | 6.5.2 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Caching.Memory | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.WindowsAzure.ConfigurationManager | 3.2.3 | — | 🔴 Mandatory | NuGet package is incompatible |
| System.Formats.Asn1 | 8.0.2 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Legacy Cryptography | 1 | 0.6% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |
| ASP.NET Framework (System.Web) | 56 | 32.2% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |

