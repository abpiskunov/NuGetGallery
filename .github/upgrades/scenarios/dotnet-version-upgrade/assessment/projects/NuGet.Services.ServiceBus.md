# src\NuGet.Services.ServiceBus\NuGet.Services.ServiceBus.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.0
- **Proposed Target Framework:** net472;netstandard2.0;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 1
- **Dependants**: 8
- **Number of Files**: 0
- **Number of Files with Incidents**: 5
- **Lines of Code**: 0
- **Estimated LOC to modify**: 10+ (at least 0.0% of the project)

## Related Projects

**Depends on (1)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Contracts\NuGet.Services.Contracts.csproj](../projects/NuGet.Services.Contracts.md)

**Depended on by (8)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Messaging\NuGet.Services.Messaging.csproj](../projects/NuGet.Services.Messaging.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGet.Services.Validation\NuGet.Services.Validation.csproj](../projects/NuGet.Services.Validation.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.Common.Job\Validation.Common.Job.csproj](../projects/Validation.Common.Job.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.ContentScan.Core\Validation.ContentScan.Core.csproj](../projects/Validation.ContentScan.Core.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.ScanAndSign.Core\Validation.ScanAndSign.Core.csproj](../projects/Validation.ScanAndSign.Core.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGet.Services.Messaging.Tests\NuGet.Services.Messaging.Tests.csproj](../projects/NuGet.Services.Messaging.Tests.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGet.Services.ServiceBus.Tests\NuGet.Services.ServiceBus.Tests.csproj](../projects/NuGet.Services.ServiceBus.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 6 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 4 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 1200 |  |
| ***Total APIs Analyzed*** | ***1210*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Extensions.DependencyInjection.Abstractions | 8.0.2 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Logging | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Newtonsoft.Json | 13.0.3 | 13.0.4 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

