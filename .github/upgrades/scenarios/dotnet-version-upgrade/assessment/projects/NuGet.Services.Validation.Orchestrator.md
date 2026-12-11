# src\NuGet.Services.Validation.Orchestrator\NuGet.Services.Validation.Orchestrator.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** DotNetCoreApp
- **Dependencies**: 5
- **Dependants**: 5
- **Number of Files**: 79
- **Number of Files with Incidents**: 10
- **Lines of Code**: 7730
- **Estimated LOC to modify**: 53+ (at least 0.7% of the project)

## Related Projects

**Depends on (5)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.Common.Job\Validation.Common.Job.csproj](../projects/Validation.Common.Job.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.ContentScan.Core\Validation.ContentScan.Core.csproj](../projects/Validation.ContentScan.Core.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.PackageSigning.Core\Validation.PackageSigning.Core.csproj](../projects/Validation.PackageSigning.Core.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.ScanAndSign.Core\Validation.ScanAndSign.Core.csproj](../projects/Validation.ScanAndSign.Core.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.Symbols.Core\Validation.Symbols.Core.csproj](../projects/Validation.Symbols.Core.md)

**Depended on by (5)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.PackageSigning.ProcessSignature\Validation.PackageSigning.ProcessSignature.csproj](../projects/Validation.PackageSigning.ProcessSignature.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\src\Validation.Symbols\Validation.Symbols.Job.csproj](../projects/Validation.Symbols.Job.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\NuGet.Services.Validation.Orchestrator.Tests\NuGet.Services.Validation.Orchestrator.Tests.csproj](../projects/NuGet.Services.Validation.Orchestrator.Tests.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\Validation.ContentScan.tests\Validation.ContentScan.Tests.csproj](../projects/Validation.ContentScan.Tests.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\k\5h1tyzn9f8hb\abpiskunov-NuGetGallery\tests\Validation.PackageSigning.ScanAndSign.Tests\Validation.PackageSigning.ScanAndSign.Tests.csproj](../projects/Validation.PackageSigning.ScanAndSign.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 14 | High - Require code changes |
| 🟡 Source Incompatible | 21 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 18 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 9348 |  |
| ***Total APIs Analyzed*** | ***9401*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Legacy Configuration System | 18 | 34.0% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |

