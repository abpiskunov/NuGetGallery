# tests\Validation.PackageSigning.Core.Tests\Validation.PackageSigning.Core.Tests.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 2
- **Dependants**: 2
- **Number of Files**: 9
- **Number of Files with Incidents**: 6
- **Lines of Code**: 1214
- **Estimated LOC to modify**: 26+ (at least 2.1% of the project)

## Related Projects

**Depends on (2)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\TestUtil\TestUtil.csproj](../projects/TestUtil.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\Validation.PackageSigning.Helpers\Tests.ContextHelpers.csproj](../projects/Tests.ContextHelpers.md)

**Depended on by (2)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\Validation.PackageSigning.ProcessSignature.Tests\Validation.PackageSigning.ProcessSignature.Tests.csproj](../projects/Validation.PackageSigning.ProcessSignature.Tests.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\Validation.PackageSigning.ValidateCertificate.Tests\Validation.PackageSigning.ValidateCertificate.Tests.csproj](../projects/Validation.PackageSigning.ValidateCertificate.Tests.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 0 | High - Require code changes |
| 🟡 Source Incompatible | 2 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 24 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 1001 |  |
| ***Total APIs Analyzed*** | ***1027*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

