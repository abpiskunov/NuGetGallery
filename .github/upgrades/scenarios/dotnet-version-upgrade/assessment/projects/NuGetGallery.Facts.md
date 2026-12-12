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
- **Number of Files with Incidents**: 71
- **Lines of Code**: 110295
- **Estimated LOC to modify**: 1115+ (at least 1.0% of the project)

## Related Projects

**Depends on (2)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGetGallery\NuGetGallery.csproj](../projects/NuGetGallery.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\NuGetGallery.Core.Facts\NuGetGallery.Core.Facts.csproj](../projects/NuGetGallery.Core.Facts.md)

**Depended on by (1)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\GitHubVulnerabilities2Db.Facts\GitHubVulnerabilities2Db.Facts.csproj](../projects/GitHubVulnerabilities2Db.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 576 | High - Require code changes |
| 🟡 Source Incompatible | 335 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 204 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 43743 |  |
| ***Total APIs Analyzed*** | ***44858*** |  |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| Deprecated Remoting & Serialization | 4 | 0.4% | Legacy .NET Remoting, BinaryFormatter, and related serialization APIs that are deprecated and removed for security reasons. Remoting provided distributed object communication but had significant security vulnerabilities. Migrate to gRPC, HTTP APIs, or modern serialization (System.Text.Json, protobuf). |
| ASP.NET Framework (System.Web) | 891 | 79.9% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |
| Legacy Configuration System | 2 | 0.2% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |

