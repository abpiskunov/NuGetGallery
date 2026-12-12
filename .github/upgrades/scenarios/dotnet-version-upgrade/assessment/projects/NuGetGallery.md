# src\NuGetGallery\NuGetGallery.csproj

[← Back to the assessment index](../../assessment.md)

## Project Info

- **Current Target Framework:** net472
- **Proposed Target Framework:** net10.0
- **SDK-style**: False
- **Project Kind:** Wap
- **Dependencies**: 16
- **Dependants**: 3
- **Number of Files**: 1369
- **Number of Files with Incidents**: 292
- **Lines of Code**: 82957
- **Estimated LOC to modify**: 8591+ (at least 10.4% of the project)

## Related Projects

**Depends on (16)** — projects this one references:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Configuration\NuGet.Services.Configuration.csproj](../projects/NuGet.Services.Configuration.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Contracts\NuGet.Services.Contracts.csproj](../projects/NuGet.Services.Contracts.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Entities\NuGet.Services.Entities.csproj](../projects/NuGet.Services.Entities.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.FeatureFlags\NuGet.Services.FeatureFlags.csproj](../projects/NuGet.Services.FeatureFlags.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.KeyVault\NuGet.Services.KeyVault.csproj](../projects/NuGet.Services.KeyVault.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Licenses\NuGet.Services.Licenses.csproj](../projects/NuGet.Services.Licenses.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Logging\NuGet.Services.Logging.csproj](../projects/NuGet.Services.Logging.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Messaging.Email\NuGet.Services.Messaging.Email.csproj](../projects/NuGet.Services.Messaging.Email.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Messaging\NuGet.Services.Messaging.csproj](../projects/NuGet.Services.Messaging.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Owin\NuGet.Services.Owin.csproj](../projects/NuGet.Services.Owin.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.ServiceBus\NuGet.Services.ServiceBus.csproj](../projects/NuGet.Services.ServiceBus.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Sql\NuGet.Services.Sql.csproj](../projects/NuGet.Services.Sql.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Validation.Issues\NuGet.Services.Validation.Issues.csproj](../projects/NuGet.Services.Validation.Issues.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGet.Services.Validation\NuGet.Services.Validation.csproj](../projects/NuGet.Services.Validation.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGetGallery.Core\NuGetGallery.Core.csproj](../projects/NuGetGallery.Core.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\NuGetGallery.Services\NuGetGallery.Services.csproj](../projects/NuGetGallery.Services.md)

**Depended on by (3)** — projects that reference this one:

- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\DatabaseMigrationTools\DatabaseMigrationTools.csproj](../projects/DatabaseMigrationTools.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\src\GalleryTools\GalleryTools.csproj](../projects/GalleryTools.md)
- [Q:\\.copilot_work\studio-home-spec30\sb\k\yj8aw805n8n2\abpiskunov-NuGetGallery\tests\NuGetGallery.Facts\NuGetGallery.Facts.csproj](../projects/NuGetGallery.Facts.md)

## API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 7526 | High - Require code changes |
| 🟡 Source Incompatible | 836 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 229 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 51264 |  |
| ***Total APIs Analyzed*** | ***59855*** |  |

## NuGet Package Issues

| Package | Current Version | Suggested Version | Severity | Issue |
| :--- | :---: | :---: | :---: | :--- |
| Autofac.Mvc5 | 4.0.2 | — | 🔴 Mandatory | NuGet package is incompatible |
| Autofac.Mvc5.Owin | 4.0.1 | — | 🔴 Mandatory | NuGet package is incompatible |
| Autofac.Owin | 4.2.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Autofac.WebApi2 | 4.1.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| EntityFramework | 6.5.1 | 6.5.2 | 🟡 Potential | NuGet package upgrade is recommended |
| HtmlSanitizer | 9.0.892 | 9.1.973 | 🔴 Mandatory | NuGet package is incompatible. Lowest version with no known vulnerabilities; the newest version is 11.0.75. |
| HtmlSanitizer | 9.0.892 | 9.1.973 | 🔵 Optional | NuGet package contains security vulnerability. Lowest version with no known vulnerabilities; the newest version is 11.0.75. |
| Lucene.Net | 3.0.3 | — | 🔴 Mandatory | NuGet package is incompatible |
| Lucene.Net.Contrib | 3.0.3 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.ApplicationInsights.Web | 2.21.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.DynamicData.EFProvider | 6.0.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.Identity.Core | 1.0.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.Razor | 3.2.9 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| Microsoft.AspNet.Web.Optimization | 1.1.3 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebApi.Core | 5.2.9 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebApi.MessageHandlers.Compression.StrongName | 1.3.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebApi.OData | 5.7.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebApi.WebHost | 5.2.9 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebHelpers | 3.2.9 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebPages | 3.2.9 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| Microsoft.AspNet.WebPages.Data | 3.2.9 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNet.WebPages.WebData | 3.2.9 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.AspNetCore.Cryptography.Internal | 8.0.10 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Bcl.Compression | 3.9.85 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.CodeDom.Providers.DotNetCompilerPlatform | 4.1.0 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| Microsoft.Data.Services | 5.8.4 | — | 🔴 Mandatory | NuGet package is incompatible |
| Microsoft.Extensions.DependencyInjection | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Http | 8.0.0 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Http.Polly | 8.0.8 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Logging | 8.0.1 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Extensions.Logging.Abstractions | 8.0.3 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Net.Http | 2.2.29 | Replace with new package System.Net.Http=4.3.4 | 🟡 Potential | NuGet package upgrade is recommended |
| Microsoft.Web.Infrastructure | 1.0.0 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| NuGet.StrongName.AnglicanGeek.MarkdownMailer | 1.2.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| NuGet.StrongName.DynamicData.EFCodeFirstProvider | 0.3.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| NuGet.StrongName.QueryInterceptor | 0.1.4237.2400 | — | 🔴 Mandatory | NuGet package is incompatible |
| NuGet.StrongName.WebActivator | 1.4.4 | — | 🔴 Mandatory | NuGet package is incompatible |
| NuGet.StrongName.WebBackgrounder.EntityFramework | 0.1.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| Owin | 1.0.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| RouteMagic | 1.1.3 | 0.2.2 | 🔴 Mandatory | NuGet package is incompatible |
| Strathweb.CacheOutput.WebApi2.StrongName | 0.9.0 | — | 🔴 Mandatory | NuGet package is incompatible |
| System.Diagnostics.Debug | 4.3.0 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| System.Linq.Expressions | 4.3.0 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| System.Net.Http | 4.3.4 | — | 🔴 Mandatory | NuGet package functionality is included with framework reference |
| System.Text.Json | 8.0.6 | 10.0.16 | 🟡 Potential | NuGet package upgrade is recommended |
| WebActivatorEx | 2.0.6 | — | 🔴 Mandatory | NuGet package is incompatible |
| WindowsAzure.Caching | 1.7.0 | — | 🔴 Mandatory | NuGet package is incompatible |

Every project affected by these packages, and the versions the repository settles on: [aggregate NuGet packages](../nuget/aggregate-packages.md).

## Binding Redirect Configuration

| Rule | Severity | Details | Recommendation |
| :--- | :---: | :--- | :--- |
| Manual redirect conflicts with auto-generated version | 🔴 Mandatory | Manual redirect for WebGrease targets 1.6.5135.21930 but auto-generation would target 1.6.0 (MSB3836 conflict) | An explicit binding redirect targets a different version than what auto-generation would produce. MSBuild will throw MSB3836 conflict error because it cannot determine which redirect wins. |
| Manual redirect conflicts with auto-generated version | 🔴 Mandatory | Manual redirect for System.Text.Json targets 8.0.0.6 but auto-generation would target 8.0.6 (MSB3836 conflict) | An explicit binding redirect targets a different version than what auto-generation would produce. MSBuild will throw MSB3836 conflict error because it cannot determine which redirect wins. |
| Manual redirect conflicts with auto-generated version | 🔴 Mandatory | Manual redirect for Microsoft.Extensions.Logging.Abstractions targets 8.0.0.3 but auto-generation would target 8.0.3 (MSB3836 conflict) | An explicit binding redirect targets a different version than what auto-generation would produce. MSBuild will throw MSB3836 conflict error because it cannot determine which redirect wins. |
| Manual redirect conflicts with auto-generated version | 🔴 Mandatory | Manual redirect for Microsoft.Extensions.Logging targets 8.0.0.1 but auto-generation would target 8.0.1 (MSB3836 conflict) | An explicit binding redirect targets a different version than what auto-generation would produce. MSBuild will throw MSB3836 conflict error because it cannot determine which redirect wins. |
| Manual redirect conflicts with auto-generated version | 🔴 Mandatory | Manual redirect for Microsoft.Extensions.DependencyInjection targets 8.0.0.1 but auto-generation would target 8.0.1 (MSB3836 conflict) | An explicit binding redirect targets a different version than what auto-generation would produce. MSBuild will throw MSB3836 conflict error because it cannot determine which redirect wins. |
| Manual redirect conflicts with auto-generated version | 🔴 Mandatory | Manual redirect for EntityFramework targets 6.0.0.0 but auto-generation would target 6.5.1 (MSB3836 conflict) | An explicit binding redirect targets a different version than what auto-generation would produce. MSBuild will throw MSB3836 conflict error because it cannot determine which redirect wins. |
| Binding redirect forces version downgrade | 🟡 Potential | Binding redirect for EntityFramework targets 6.0.0.0 but package provides 6.5.1 | A binding redirect's newVersion is lower than the version provided by the NuGet package. This forced downgrade usually causes a load failure at runtime because the expected assembly version is not available. |
| Binding redirect forces version downgrade | 🟡 Potential | Binding redirect for Microsoft.Extensions.DependencyInjection targets 8.0.0.1 but package provides 8.0.1 | A binding redirect's newVersion is lower than the version provided by the NuGet package. This forced downgrade usually causes a load failure at runtime because the expected assembly version is not available. |
| Binding redirect forces version downgrade | 🟡 Potential | Binding redirect for Microsoft.Extensions.Logging targets 8.0.0.1 but package provides 8.0.1 | A binding redirect's newVersion is lower than the version provided by the NuGet package. This forced downgrade usually causes a load failure at runtime because the expected assembly version is not available. |
| Binding redirect forces version downgrade | 🟡 Potential | Binding redirect for Microsoft.Extensions.Logging.Abstractions targets 8.0.0.3 but package provides 8.0.3 | A binding redirect's newVersion is lower than the version provided by the NuGet package. This forced downgrade usually causes a load failure at runtime because the expected assembly version is not available. |
| Binding redirect forces version downgrade | 🟡 Potential | Binding redirect for System.Text.Json targets 8.0.0.6 but package provides 8.0.6 | A binding redirect's newVersion is lower than the version provided by the NuGet package. This forced downgrade usually causes a load failure at runtime because the expected assembly version is not available. |

## Project Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| WCF Data Services | 24 | 0.3% | WCF Data Services (OData) APIs for exposing data through OData endpoints that are not supported in .NET Core/.NET. WCF Data Services provided OData v1-v3 support but is obsolete. Migrate to OData v4+ libraries or ASP.NET Core OData. |
| Deprecated Remoting & Serialization | 4 | 0.0% | Legacy .NET Remoting, BinaryFormatter, and related serialization APIs that are deprecated and removed for security reasons. Remoting provided distributed object communication but had significant security vulnerabilities. Migrate to gRPC, HTTP APIs, or modern serialization (System.Text.Json, protobuf). |
| WCF Client APIs | 45 | 0.5% | WCF client-side APIs for building service clients that communicate with WCF services. These APIs are available as exact equivalents via NuGet packages - add System.ServiceModel.* NuGet packages (System.ServiceModel.Http, System.ServiceModel.Primitives, System.ServiceModel.NetTcp, etc.) |
| Legacy Cryptography | 2 | 0.0% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |
| ASP.NET Framework (System.Web) | 8233 | 95.8% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |
| Legacy Configuration System | 6 | 0.1% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |

