# tests\NuGet.Services.Validation.Orchestrator.Tests\NuGet.Services.Validation.Orchestrator.Tests.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 3
- **Dependants**: 0
- **Number of Files**: 34
- **Number of Files with Incidents**: 6
- **Lines of Code**: 12989
- **Estimated LOC to modify**: 67+ (at least 0.5% of the project)

## Related Projects

**Depends on (3)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Validation.Orchestrator\NuGet.Services.Validation.Orchestrator.csproj](../projects/NuGet.Services.Validation.Orchestrator.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\tests\TestUtil\TestUtil.csproj](../projects/TestUtil.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\tests\Validation.PackageSigning.Helpers\Tests.ContextHelpers.csproj](../projects/Tests.ContextHelpers.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 9 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 58 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 13570 |  |
| ***Total APIs Analyzed*** | ***13637*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Legacy Configuration System | 9 | 13.4% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |

