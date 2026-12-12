# src\Validation.Common.Job\Validation.Common.Job.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472;netstandard2.1
- **Proposed Target Framework:** net472;netstandard2.1;net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 3
- **Dependants**: 10
- **Number of Files**: 0
- **Number of Files with Incidents**: 14
- **Lines of Code**: 0
- **Estimated LOC to modify**: 38+ (at least 0.0% of the project)

## Related Projects

**Depends on (3)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Jobs.Common\NuGet.Jobs.Common.csproj](../projects/NuGet.Jobs.Common.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.ServiceBus\NuGet.Services.ServiceBus.csproj](../projects/NuGet.Services.ServiceBus.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Storage\NuGet.Services.Storage.csproj](../projects/NuGet.Services.Storage.md)

**Depended on by (10)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\AccountDeleter\AccountDeleter.csproj](../projects/AccountDeleter.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Revalidate\NuGet.Services.Revalidate.csproj](../projects/NuGet.Services.Revalidate.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.V3\NuGet.Services.V3.csproj](../projects/NuGet.Services.V3.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Validation.Orchestrator\NuGet.Services.Validation.Orchestrator.csproj](../projects/NuGet.Services.Validation.Orchestrator.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\PackageHash\PackageHash.csproj](../projects/PackageHash.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\UpdateBlobProperties\UpdateBlobProperties.csproj](../projects/UpdateBlobProperties.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Validation.PackageSigning.Core\Validation.PackageSigning.Core.csproj](../projects/Validation.PackageSigning.Core.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Validation.PackageSigning.RevalidateCertificate\Validation.PackageSigning.RevalidateCertificate.csproj](../projects/Validation.PackageSigning.RevalidateCertificate.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Validation.PackageSigning.ValidateCertificate\Validation.PackageSigning.ValidateCertificate.csproj](../projects/Validation.PackageSigning.ValidateCertificate.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\Validation.Symbols.Core\Validation.Symbols.Core.csproj](../projects/Validation.Symbols.Core.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 4 | High - Require code changes |
| 🟡 Source Incompatible | 8 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 26 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 3362 |  |
| ***Total APIs Analyzed*** | ***3400*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Microsoft.Extensions.DependencyInjection | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Options.ConfigurationExtensions | 8.0.0 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| System.Formats.Asn1 | 8.0.2 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

