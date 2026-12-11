# tests\NuGetGallery.Facts\NuGetGallery.Facts.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: True
- **Project Kind:** ClassLibrary
- **Dependencies**: 2
- **Dependants**: 1
- **Number of Files**: 302
- **Number of Files with Incidents**: 25
- **Lines of Code**: 110295
- **Estimated LOC to modify**: 123+ (at least 0.1% of the project)

## Related Projects

**Depends on (2)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\tests\NuGetGallery.Core.Facts\NuGetGallery.Core.Facts.csproj](../projects/NuGetGallery.Core.Facts.md)

**Depended on by (1)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec29\sb\m38maw4kkr8c\abpiskunov-NuGetGallery\tests\GitHubVulnerabilities2Db.Facts\GitHubVulnerabilities2Db.Facts.csproj](../projects/GitHubVulnerabilities2Db.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 4 | High - Require code changes |
| 🟡 Source Incompatible | 2 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 117 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 10296 |  |
| ***Total APIs Analyzed*** | ***10419*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Deprecated Remoting & Serialization | 4 | 3.3% | Legacy .NET Remoting, BinaryFormatter, and related serialization APIs that are deprecated and removed for security reasons. Remoting provided distributed object communication but had significant security vulnerabilities. Migrate to gRPC, HTTP APIs, or modern serialization (System.Text.Json, protobuf). |

