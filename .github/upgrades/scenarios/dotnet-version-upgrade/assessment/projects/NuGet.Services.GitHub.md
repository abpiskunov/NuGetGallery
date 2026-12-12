# src\NuGet.Services.Github\NuGet.Services.GitHub.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 2
- **Dependants**: 2
- **Number of Files**: 0
- **Number of Files with Incidents**: 5
- **Lines of Code**: 0
- **Estimated LOC to modify**: 19+ (at least 0.0% of the project)

## Related Projects

**Depends on (2)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGet.Services.Cursor\NuGet.Services.Cursor.csproj](../projects/NuGet.Services.Cursor.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\NuGetGallery.Services\NuGetGallery.Services.csproj](../projects/NuGetGallery.Services.md)

**Depended on by (2)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2Db\GitHubVulnerabilities2Db.csproj](../projects/GitHubVulnerabilities2Db.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\8jv4x16xk7sh\abpiskunov-NuGetGallery\src\GitHubVulnerabilities2v3\GitHubVulnerabilities2V3.csproj](../projects/GitHubVulnerabilities2V3.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 10 | High - Require code changes |
| 🟡 Source Incompatible | 0 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 9 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 1201 |  |
| ***Total APIs Analyzed*** | ***1220*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| IdentityModel & Claims-based Security | 10 | 52.6% | Windows Identity Foundation (WIF), SAML, and claims-based authentication APIs that have been replaced by modern identity libraries. WIF was the original identity framework for .NET Framework. Migrate to Microsoft.IdentityModel.* packages (modern identity stack). |

