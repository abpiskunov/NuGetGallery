# .NET 10 upgrade assessment (synthesis)

Repository: abpiskunov/NuGetGallery, commit `8415738427c9768a275e8e32c9c583fd08c668fe`.
Target: .NET 10 (LTS) (decision `target-framework`, source user). Scope: all .NET projects in the repository, no exclusions.
No code was changed by this synthesis and no rescan was run. This file supersedes the earlier synthesis written against commit `29a88885c`.

## 1. Coverage check

The scope is 143 projects (src 80, tests 62, tools 1). Each project appears exactly once in section 8 and in exactly one scan scope below. Scan scope lists were read from the six scan assessments; the project files were enumerated from the checkout at the commit above (143 `.csproj`).

| Scan | Task | Scope | Projects | Current assessment | Status |
|---|---|---|---|---|---|
| A | tsk_01M8QCZVA3RJDS31YDMG7WB111 | `src/AccountDeleter` .. `src/NuGet.Services.Entities` | 27 | assessment_01M8QD0ZBW20J9497XCCHJ5JG7 | completed, 27/27 published |
| B | tsk_01M8QCZVA3RJDS31YDMG7WB112 | `src/NuGet.Services.FeatureFlags` .. `src/NuGetGallery.AppHost` | 27 | assessment_01M8QD16MGY6Y2PBZWGVVWSZ0Q | completed, 27/27 analyzed |
| C | tsk_01M8QCZVA3RJDS31YDMG7WB113 | `src/NuGetGallery.Core` .. `src/VerifyMicrosoftPackage` + `tools/AzureSqlConnectionTest` | 27 (26 src + 1 tools) | assessment_01M8QD15ZGRYPHQ9JCM5ZK8XV1 | completed, 27/27 published |
| D | tsk_01M8QCZVA3RJDS31YDMG7WB114 | `tests/AccountDeleter.Facts` .. `tests/NuGet.Services.FeatureFlags.Tests` | 21 | assessment_01M8QDAJ9JCWGKF91DKA9N9GBY | completed, 21/21 analyzed |
| E | tsk_01M8QCZVA3RJDS31YDMG7WB115 | `tests/NuGet.Services.KeyVault.Tests` .. `tests/SplitLargeFiles.Tests` | 21 | assessment_01M8QE4XN4SRR60AQCR42ZQ18M | completed, 21/21 analyzed (276 incidents, 23 mandatory) |
| F | tsk_01M8QCZVA3RJDS31YDMG7WB116 | `tests/Stats.PostProcessReports.Tests` .. `tests/VerifyMicrosoftPackage.Facts` | 20 | assessment_01M8QDE0RHS1KCR5WTMG75P2SD | completed |

Total 27 + 27 + 27 + 21 + 21 + 20 = 143. Missing: none. Duplicated: none. Scan boundaries are contiguous in case-insensitive path order within `src/` and `tests/`.

Caveats:
- Every scan assessment carries the analyzer's generic "incomplete inventory/findings coverage; absence is not resolution" warning per project. It is advisory, not a failure status.
- Scan E has a superseded failed assessment (assessment_01M8QDC064DBEHJGW0QYTSKSBY, lease expired). Only assessment_01M8QE4XN4SRR60AQCR42ZQ18M counts.
- The per-project columns in section 8 (TFM, format, packages, project references, blockers) were read from the committed project files; the blocker column is a package/format heuristic, not analyzer findings. Detailed incidents live in the live graph under each scan assessment.
- `src/Stats.Warehouse` is an SSDT project, is not a `.csproj`, is not among the 143 and needs no retarget.

## 2. Target frameworks today

| TargetFramework(s) | Projects |
|---|---|
| `net472` | 106 |
| `net472;netstandard2.0` | 16 |
| `net472;netstandard2.1` | 11 |
| `net10.0` | 5 (already on target) |
| `net8.0` | 2 |
| `net6.0` | 1 |
| `net472` via `TargetFrameworkVersion` v4.7.2 (non-SDK) | 2 |

135 projects target net472 (including the 2 non-SDK ones). Format: 141 SDK-style (139 `Microsoft.NET.Sdk`, 1 `Microsoft.NET.Sdk.Web`, 1 `Aspire.AppHost.Sdk/13.5.3`) and 2 legacy: `src/NuGetGallery/NuGetGallery.csproj`, `src/NuGetCDNRedirect/NuGetCDNRedirect.csproj`.

## 3. Shared inputs

| Input | Finding |
|---|---|
| `global.json` | SDK `8.0.318`, `rollForward: latestMajor`, `allowPrerelease: false`. Must move to a .NET 10 SDK. |
| `Directory.Build.props` | Absent. |
| `Directory.Build.targets` | Root file: authors/license/symbols metadata, disables SDK assembly-version attribute generation, adds `MicroBuild.Core`, `Microsoft.CodeAnalysis.NetAnalyzers`, `Microsoft.SourceLink.GitHub` to every project. |
| `Directory.Packages.props` | Central package management (about 161 `PackageVersion` entries); package bumps go in this one file. |
| `NuGet.config` | `clear`ed sources: `dotnet-tools`, `azure-default` (packagefeedproxy.microsoft.io), `nuget-build`, with `packageSourceMapping`. New or replacement packages (for example `Microsoft.Data.SqlClient`, `Microsoft.AspNetCore.*`) need a mapping pattern or restore fails. |
| `packages.config` | Only at the repository root, belongs to no project. |
| `sign.thirdparty.props` | Third-party signing props at the repository root; no `.csproj` imports it directly. |
| Solutions | `NuGetGallery.sln`, `NuGet.Jobs.sln`, `NuGet.Server.Common.sln`, `NuGet.Jobs.FunctionalTests.sln`, `NuGetGallery.FunctionalTests.sln`, `NuGetGallery.Aspire.slnx`. |
| CI pins | `.pipelines/NuGetGallery-CI.yml`, `NuGetGallery-CI-dnceng.yml`, `Release-trigger.yml`, `build.ps1`, `build.shared.ps1`, `test.ps1`, `.github/workflows/`: review for SDK/agent/TFM pins during the upgrade. |

## 4. Resolved projects

resolved: all 143 projects are `picked` (scope.include = both repositories, no exclusions). No related project outside the 143 was found: the scan graph publications contain project reference edges only among these projects, and `eShopUpgrade` has no dependency on or from NuGetGallery.

## 5. Blockers and unresolved decisions

1. **`src/NuGetGallery` host**: legacy non-SDK classic ASP.NET MVC on System.Web with OWIN. It needs SDK-style conversion (`convert_dotnet_project_to_sdk_style`) and a strategy decision (port to ASP.NET Core, optionally bridged by `Microsoft.AspNetCore.SystemWebAdapters`, versus keeping the host on net472). Its dependents (`GalleryTools`, `DatabaseMigrationTools`, `tests/NuGetGallery.Facts`, `tests/GitHubVulnerabilities2Db.Facts`, functional tests) cannot leave net472 before it does.
2. **`src/NuGetCDNRedirect`**: legacy non-SDK classic ASP.NET, no references; independent, same conversion and hosting decision.
3. **Data access**: `System.Data.SqlClient` and EntityFramework 6 are used widely. Decide between keeping them and moving to `Microsoft.Data.SqlClient` / EF Core.
4. **Legacy ASP.NET/OWIN packages** (`Microsoft.AspNet.*`, `Microsoft.Owin.*`, `Autofac.Mvc5.Owin`, `Autofac.Owin`, WebApi OData) have no direct net10 build.
5. **Legacy Azure SDK** (`WindowsAzure.Storage` and similar) used by many jobs needs replacement with `Azure.*` packages.
6. **Library targeting policy**: 27 libraries multi-target `net472` plus `netstandard2.0/2.1`. Decide whether to add `net10.0`, replace net472, or keep the netstandard asset.
7. **SDK pin** in `global.json` and any pipeline SDK settings must follow .NET 10; `NuGet.config` source mappings must cover new packages.
8. Analyzer coverage is advisory; a restore and build of the first wave is the real proof.

## 6. Dependency structure (from project references)

Most depended-on projects are `NuGet.Jobs.Common`, `NuGet.Services.Contracts`, `NuGet.Services.Storage`, `Validation.Common.Job`, `tests/TestUtil`, `tests/Validation.PackageSigning.Helpers`, `NuGet.Services.KeyVault` and `NuGet.Services.ServiceBus`. Per-project direct references are listed in section 8.

## 7. Proposed delivery waves

Clusters are not delivery waves; each wave Stage refines its own membership.

1. **Wave 0 - decision spikes (findings only)**: NuGetGallery hosting strategy, SqlClient/EF direction, library multi-target policy.
2. **Wave 1 - already-modern and leaf libraries**: the 5 net10.0, 2 net8.0 and 1 net6.0 projects plus leaf libraries and their tests; update `global.json` and central package versions.
3. **Wave 2 - shared libraries and test helpers**: `NuGetGallery.Core`, `NuGet.Jobs.Common` prerequisites, `tests/TestUtil`, `Validation.PackageSigning.Helpers`.
4. **Wave 3 - job and validation executables and their tests**.
5. **Wave 4 - NuGetGallery host and dependents** (conversion, host retarget per spike, `GalleryTools`, `DatabaseMigrationTools`, `NuGetCDNRedirect`, `NuGetGallery.Facts`, functional tests).
6. **Final validation Stage**: depends on every code-changing wave; restore, build and test all 143 projects.

Soft-checkpoint signals present: more than one wave, more than 50 projects, ASP.NET host in scope, blockers reported.

## 8. Per-project inventory (143 projects)

Columns: path (relative to its root), root, scan, TFM, format, output type, package references (versions are central), project references, blockers.

| Project | Root | Scan | TFM | Format | Output | Packages | Project references | Blockers |
|---|---|---|---|---|---|---|---|---|
| `AccountDeleter/AccountDeleter.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGetGallery.Services, Validation.Common.Job | net472 retarget |
| `ArchivePackages/ArchivePackages.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | WindowsAzure.Storage | NuGet.Jobs.Common | net472 retarget; legacy Azure SDK |
| `Catalog/NuGet.Services.Metadata.Catalog.csproj` | src | A | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Azure.Storage.Blobs, dotNetRDF, NuGet.StrongName.json-ld.net | NuGet.Protocol.Catalog, NuGet.Services.Configuration, NuGet.Services.Logging, NuGet.Services.Sql, NuGet.Services.Storage, NuGetGallery.Core | net472 retarget |
| `CopyAzureContainer/CopyAzureContainer.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | System.ComponentModel.EventBasedAsync, WindowsAzure.Storage | NuGet.Jobs.Common | net472 retarget; legacy Azure SDK |
| `DatabaseMigrationTools/DatabaseMigrationTools.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | EntityFramework | NuGet.Services.CatalogValidation, NuGet.Services.DatabaseMigration, NuGet.Services.Validation, NuGetGallery | net472 retarget; EntityFramework 6 |
| `Gallery.CredentialExpiration/Gallery.CredentialExpiration.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.Storage, NuGetGallery.Core | net472 retarget |
| `Gallery.Maintenance/Gallery.Maintenance.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common | net472 retarget |
| `GalleryTools/GalleryTools.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | CsvHelper, Knapcode.MiniZip, Microsoft.Extensions.CommandLineUtils | GitHubVulnerabilities2Db, NuGetGallery | net472 retarget |
| `GitHubVulnerabilities2Db/GitHubVulnerabilities2Db.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.Cursor, NuGet.Services.GitHub, NuGetGallery.Services | net472 retarget |
| `GitHubVulnerabilities2v3/GitHubVulnerabilities2V3.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.Cursor, NuGet.Services.GitHub, NuGetGallery.Core | net472 retarget |
| `Microsoft.PackageManagement.Search.Web/Microsoft.PackageManagement.Search.Web.csproj` | src | A | `net6.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.ApplicationInsights.AspNetCore, Microsoft.AspNetCore.Http, System.Drawing.Common | NuGet.Services.AzureSearch | none flagged |
| `Ng/Ng.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | Serilog.Sinks.File | NuGet.Jobs.Catalog2Registration, NuGet.Services.Metadata.Catalog.Monitoring, NuGet.Services.Storage | net472 retarget |
| `NuGet.Jobs.Auxiliary2AzureSearch/NuGet.Jobs.Auxiliary2AzureSearch.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.AzureSearch | net472 retarget |
| `NuGet.Jobs.Catalog2AzureSearch/NuGet.Jobs.Catalog2AzureSearch.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Services.AzureSearch, NuGet.Services.Metadata.Catalog | net472 retarget |
| `NuGet.Jobs.Catalog2Registration/NuGet.Jobs.Catalog2Registration.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.V3 | net472 retarget |
| `NuGet.Jobs.Common/NuGet.Jobs.Common.csproj` | src | A | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Autofac.Extensions.DependencyInjection, Azure.Data.Tables, Dapper.StrongName, Microsoft.Extensions.DependencyInjection, Microsoft.Extensions.Options.ConfigurationExtensions, System.Data.SqlClient | NuGet.Services.Configuration, NuGet.Services.FeatureFlags, NuGet.Services.Logging, NuGet.Services.Messaging.Email, NuGet.Services.Sql, NuGet.Services.Storage, NuGetGallery.Core | net472 retarget; System.Data.SqlClient |
| `NuGet.Jobs.Db2AzureSearch/NuGet.Jobs.Db2AzureSearch.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.AzureSearch | net472 retarget |
| `NuGet.Jobs.GitHubIndexer/NuGet.Jobs.GitHubIndexer.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) | Exe | LibGit2Sharp, NuGet.StrongName.Octokit | NuGet.Jobs.Common | net472 retarget |
| `NuGet.Protocol.Catalog/NuGet.Protocol.Catalog.csproj` | src | A | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.Logging.Abstractions, Newtonsoft.Json, NuGet.Protocol, System.Formats.Asn1, System.Text.Json | - | net472 retarget |
| `NuGet.Services.AzureSearch/NuGet.Services.AzureSearch.csproj` | src | A | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Azure.Identity, Azure.Search.Documents, Microsoft.Azure.Kusto.Data, Microsoft.Rest.ClientRuntime, System.Text.Encodings.Web, System.Text.Json | NuGet.Services.V3 | net472 retarget |
| `NuGet.Services.Build/NuGet.Services.Build.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.VisualStudio.Setup.Configuration.Interop | - | net472 retarget |
| `NuGet.Services.CatalogValidation/NuGet.Services.CatalogValidation.csproj` | src | A | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, EntityFramework, NuGet.Versioning, System.Text.Json | NuGet.Services.Validation | net472 retarget; EntityFramework 6 |
| `NuGet.Services.Configuration/NuGet.Services.Configuration.csproj` | src | A | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.Configuration.Abstractions, Microsoft.Extensions.Configuration.Binder, Microsoft.Extensions.Configuration.EnvironmentVariables, Microsoft.Extensions.Configuration.FileExtensions, Microsoft.Extensions.Configuration.Json, Microsoft.Extensions.Options | NuGet.Services.KeyVault | net472 retarget |
| `NuGet.Services.Contracts/NuGet.Services.Contracts.csproj` | src | A | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | - | - | net472 retarget |
| `NuGet.Services.Cursor/NuGet.Services.Cursor.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) |  | System.Text.Json | NuGet.Services.Storage | net472 retarget |
| `NuGet.Services.DatabaseMigration/NuGet.Services.DatabaseMigration.csproj` | src | A | `net472` | SDK (Microsoft.NET.Sdk) |  | EntityFramework, System.Data.SqlClient | NuGet.Jobs.Common | net472 retarget; System.Data.SqlClient; EntityFramework 6 |
| `NuGet.Services.Entities/NuGet.Services.Entities.csproj` | src | A | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Newtonsoft.Json, NuGet.Frameworks, System.ComponentModel.Annotations, System.Data.SqlClient | - | net472 retarget; System.Data.SqlClient |
| `NuGet.Services.FeatureFlags/NuGet.Services.FeatureFlags.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.Logging | - | net472 retarget |
| `NuGet.Services.GitHub/NuGet.Services.GitHub.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) |  | Autofac, Octokit, System.IdentityModel.Tokens.Jwt | NuGet.Services.Cursor, NuGetGallery.Services | net472 retarget |
| `NuGet.Services.Incidents/NuGet.Services.Incidents.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Newtonsoft.Json | - | net472 retarget |
| `NuGet.Services.KeyVault/NuGet.Services.KeyVault.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, Azure.Identity, Azure.Security.KeyVault.Keys, Azure.Security.KeyVault.Secrets, Microsoft.Extensions.Logging.Abstractions, Newtonsoft.Json, System.Text.Json | - | net472 retarget |
| `NuGet.Services.Licenses/NuGet.Services.Licenses.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | NuGet.Packaging, System.Formats.Asn1 | - | net472 retarget |
| `NuGet.Services.Logging/NuGet.Services.Logging.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.ApplicationInsights, Microsoft.ApplicationInsights.DependencyCollector, Microsoft.Extensions.Logging, Newtonsoft.Json, Serilog.Enrichers.Environment, Serilog.Enrichers.Process, Serilog.Extensions.Logging, Serilog.Sinks.ApplicationInsights, Serilog.Sinks.Console, SerilogTraceListener | NuGet.Services.Contracts | net472 retarget; System.Web |
| `NuGet.Services.Messaging.Email/NuGet.Services.Messaging.Email.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, Markdig.Signed, NuGet.StrongName.AnglicanGeek.MarkdownMailer | NuGet.Services.Messaging | net472 retarget; System.Web |
| `NuGet.Services.Messaging/NuGet.Services.Messaging.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, Microsoft.Extensions.Logging | NuGet.Services.Contracts, NuGet.Services.ServiceBus | net472 retarget |
| `NuGet.Services.Metadata.Catalog.Monitoring/NuGet.Services.Metadata.Catalog.Monitoring.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) |  | Autofac.Extensions.DependencyInjection, Microsoft.Extensions.DependencyInjection | NuGet.Services.Metadata.Catalog, NuGet.Services.Storage | net472 retarget |
| `NuGet.Services.Owin/NuGet.Services.Owin.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Owin | - | net472 retarget; ASP.NET/OWIN packages |
| `NuGet.Services.Revalidate/NuGet.Services.Revalidate.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Services.Status, Validation.Common.Job, Validation.PackageSigning.Core | net472 retarget; System.Web |
| `NuGet.Services.SearchService.Core/NuGet.Services.SearchService.Core.csproj` | src | B | `net8.0` | SDK (Microsoft.NET.Sdk.Web) |  | - | Microsoft.PackageManagement.Search.Web | none flagged |
| `NuGet.Services.ServiceBus/NuGet.Services.ServiceBus.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, Azure.Identity, Azure.Messaging.ServiceBus, Microsoft.Extensions.DependencyInjection.Abstractions, Microsoft.Extensions.Logging, Newtonsoft.Json, System.Text.Json | NuGet.Services.Contracts | net472 retarget |
| `NuGet.Services.Sql/NuGet.Services.Sql.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.Logging.Abstractions, Microsoft.Identity.Client, System.Data.SqlClient | NuGet.Services.KeyVault | net472 retarget; System.Data.SqlClient |
| `NuGet.Services.Status.Table/NuGet.Services.Status.Table.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, Azure.Data.Tables, System.Text.Json | NuGet.Services.Status | net472 retarget |
| `NuGet.Services.Status/NuGet.Services.Status.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Newtonsoft.Json | - | net472 retarget |
| `NuGet.Services.Storage/NuGet.Services.Storage.csproj` | src | B | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Azure.Data.Tables, Azure.Identity, Azure.Storage.Blobs, Azure.Storage.Queues, Microsoft.Extensions.Logging.Abstractions, Newtonsoft.Json, System.Text.Json | - | net472 retarget |
| `NuGet.Services.Testing.Entities/NuGet.Services.Testing.Entities.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq | NuGet.Services.Validation | net472 retarget |
| `NuGet.Services.V3/NuGet.Services.V3.csproj` | src | B | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | WindowsAzure.Storage | NuGet.Services.Metadata.Catalog, Validation.Common.Job | net472 retarget; legacy Azure SDK |
| `NuGet.Services.Validation.Issues/NuGet.Services.Validation.Issues.csproj` | src | B | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Newtonsoft.Json | NuGet.Services.Contracts | net472 retarget |
| `NuGet.Services.Validation.Orchestrator/NuGet.Services.Validation.Orchestrator.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | Validation.Common.Job, Validation.ContentScan.Core, Validation.PackageSigning.Core, Validation.ScanAndSign.Core, Validation.Symbols.Core | net472 retarget |
| `NuGet.Services.Validation/NuGet.Services.Validation.csproj` | src | B | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, EntityFramework, NuGet.Versioning, System.Text.Json | NuGet.Services.Contracts, NuGet.Services.ServiceBus | net472 retarget; EntityFramework 6 |
| `NuGet.SupportRequests.Notifications/NuGet.SupportRequests.Notifications.csproj` | src | B | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common | net472 retarget |
| `NuGetCDNRedirect/NuGetCDNRedirect.csproj` | src | B | `net472 (TargetFrameworkVersion)` | legacy | Library | Microsoft.ApplicationInsights.Web, Microsoft.AspNet.Mvc, Microsoft.AspNet.Web.Optimization, Microsoft.CodeDom.Providers.DotNetCompilerPlatform, Newtonsoft.Json | - | non-SDK format (convert first); net472 retarget; System.Web; ASP.NET/OWIN packages |
| `NuGetGallery.AppHost.Config/NuGetGallery.AppHost.Config.csproj` | src | B | `net10.0` | SDK (Microsoft.NET.Sdk) |  | - | - | none flagged |
| `NuGetGallery.AppHost.Tools/NuGetGallery.AppHost.Tools.csproj` | src | B | `net10.0` | SDK (Microsoft.NET.Sdk) | Exe | Azure.Identity, Azure.Search.Documents, Azure.Storage.Blobs, Microsoft.Extensions.Configuration, Microsoft.Extensions.Configuration.Binder, Microsoft.Extensions.Configuration.EnvironmentVariables | NuGetGallery.AppHost.Config | none flagged |
| `NuGetGallery.AppHost/NuGetGallery.AppHost.csproj` | src | B | `net10.0` | SDK (Aspire.AppHost.Sdk/13.5.3) | Exe | Aspire.Hosting.Azure.Search, Aspire.Hosting.Azure.Storage, Azure.Search.Documents, EntityFramework, System.Data.SqlClient | Ng, NuGet.Jobs.Auxiliary2AzureSearch, NuGet.Jobs.Catalog2AzureSearch, NuGet.Jobs.Catalog2Registration, NuGet.Jobs.Db2AzureSearch, NuGet.Services.SearchService.Core, NuGetGallery.AppHost.Config, NuGetGallery.AppHost.Tools | System.Data.SqlClient; EntityFramework 6 |
| `NuGetGallery.Core/NuGetGallery.Core.csproj` | src | C | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Azure.Core, Azure.Identity, Azure.Storage.Blobs, EntityFramework, Microsoft.Data.Services.Client, Microsoft.Extensions.Caching.Memory, Microsoft.WindowsAzure.ConfigurationManager, NuGet.Packaging, System.Formats.Asn1, System.Text.Json | NuGet.Services.Entities, NuGet.Services.FeatureFlags, NuGet.Services.Messaging.Email, NuGet.Services.Validation, NuGet.Services.Validation.Issues | net472 retarget; System.Web; EntityFramework 6; legacy Azure SDK |
| `NuGetGallery.Services/NuGetGallery.Services.csproj` | src | C | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Microsoft.ApplicationInsights, Microsoft.AspNet.Mvc, Microsoft.AspNetCore.Cryptography.KeyDerivation, Microsoft.Bcl.Memory, Microsoft.Identity.Web, Microsoft.Owin, Microsoft.Owin.Host.SystemWeb, Microsoft.Owin.Security, Microsoft.Owin.Security.Cookies, Microsoft.Owin.Security.MicrosoftAccount, Microsoft.Owin.Security.OpenIdConnect, Microsoft.Security.Utilities.Core, NuGet.Protocol, NuGet.StrongName.WebBackgrounder, System.Runtime, System.Text.Json | NuGet.Services.Configuration, NuGet.Services.Logging, NuGetGallery.Core | net472 retarget; ASP.NET/OWIN packages |
| `NuGetGallery/NuGetGallery.csproj` | src | C | `net472 (TargetFrameworkVersion)` | legacy | Library | Autofac, Autofac.Extensions.DependencyInjection, Autofac.Mvc5, Autofac.Mvc5.Owin, Autofac.Owin, Autofac.WebApi2, CommonMark.NET, d3, EntityFramework, HtmlSanitizer, Lucene.Net, Lucene.Net.Contrib, Microsoft.ApplicationInsights.TraceListener, Microsoft.ApplicationInsights.Web, Microsoft.AspNet.DynamicData.EFProvider, Microsoft.AspNet.Identity.Core, Microsoft.AspNet.Razor, Microsoft.AspNet.Web.Optimization, Microsoft.AspNet.WebApi.Client, Microsoft.AspNet.WebApi.Core, Microsoft.AspNet.WebApi.MessageHandlers.Compression.StrongName, Microsoft.AspNet.WebApi.OData, Microsoft.AspNet.WebApi.WebHost, Microsoft.AspNet.WebHelpers, Microsoft.AspNet.WebPages, Microsoft.AspNet.WebPages.Data, Microsoft.AspNet.WebPages.WebData, Microsoft.AspNetCore.Cryptography.Internal, Microsoft.Bcl.Compression, Microsoft.CodeDom.Providers.DotNetCompilerPlatform, Microsoft.Data.Services, Microsoft.Extensions.DependencyInjection, Microsoft.Extensions.Http, Microsoft.Extensions.Http.Polly, Microsoft.Extensions.Logging, Microsoft.Extensions.Logging.Abstractions, Microsoft.Net.Http, Microsoft.Web.Infrastructure, Microsoft.Web.Xdt, Modernizr, Moment.js, MvcTreeView, NuGet.StrongName.AnglicanGeek.MarkdownMailer, NuGet.StrongName.DynamicData.EFCodeFirstProvider, NuGet.StrongName.elmah, NuGet.StrongName.elmah.sqlserver, NuGet.StrongName.QueryInterceptor, NuGet.StrongName.WebActivator, NuGet.StrongName.WebBackgrounder.EntityFramework, Owin, RouteMagic, SharpZipLib, Strathweb.CacheOutput.WebApi2.StrongName, System.Data.SqlClient, System.Diagnostics.Debug, System.Linq.Expressions, System.Net.Http, System.Text.Json, WebActivatorEx, WebGrease, WindowsAzure.Caching | NuGet.Services.Configuration, NuGet.Services.Contracts, NuGet.Services.Entities, NuGet.Services.FeatureFlags, NuGet.Services.KeyVault, NuGet.Services.Licenses, NuGet.Services.Logging, NuGet.Services.Messaging, NuGet.Services.Messaging.Email, NuGet.Services.Owin, NuGet.Services.ServiceBus, NuGet.Services.Sql, NuGet.Services.Validation, NuGet.Services.Validation.Issues, NuGetGallery.Core, NuGetGallery.Services | non-SDK format (convert first); net472 retarget; System.Web; System.Data.SqlClient; EntityFramework 6; ASP.NET/OWIN packages; legacy Azure SDK |
| `PackageHash/PackageHash.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Services.Cursor, Validation.Common.Job | net472 retarget |
| `PackageLagMonitor/Monitoring.PackageLag.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Protocol.Catalog | net472 retarget |
| `SnapshotAzureBlob/SnapshotAzureBlob.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | System.ComponentModel.EventBasedAsync, WindowsAzure.Storage | NuGet.Jobs.Common | net472 retarget; legacy Azure SDK |
| `SplitLargeFiles/SplitLargeFiles.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | Newtonsoft.Json, SharpZipLib, WindowsAzure.Storage | NuGet.Services.KeyVault | net472 retarget; legacy Azure SDK |
| `Stats.AggregateCdnDownloadsInGallery/Stats.AggregateCdnDownloadsInGallery.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.AzureSearch, NuGet.Services.Metadata.Catalog | net472 retarget |
| `Stats.AzureCdnLogs.Common/Stats.AzureCdnLogs.Common.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) |  | Azure.Storage.Blobs, Microsoft.Extensions.Logging.Abstractions, Newtonsoft.Json, SharpZipLib | NuGet.Services.Storage | net472 retarget |
| `Stats.CDNLogsSanitizer/Stats.CDNLogsSanitizer.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, Stats.AzureCdnLogs.Common | net472 retarget |
| `Stats.CollectAzureChinaCDNLogs/Stats.CollectAzureChinaCDNLogs.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, Stats.AzureCdnLogs.Common | net472 retarget |
| `Stats.CreateAzureCdnWarehouseReports/Stats.CreateAzureCdnWarehouseReports.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | NuGet.Versioning | NuGet.Jobs.Common, Stats.AzureCdnLogs.Common | net472 retarget |
| `Stats.PostProcessReports/Stats.PostProcessReports.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.Storage | net472 retarget |
| `StatusAggregator/StatusAggregator.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Jobs.Common, NuGet.Services.Incidents, NuGet.Services.Status.Table, Validation.PackageSigning.Core | net472 retarget |
| `UpdateBlobProperties/UpdateBlobProperties.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Services.Cursor, Validation.Common.Job | net472 retarget |
| `Validation.Common.Job/Validation.Common.Job.csproj` | src | C | `net472;netstandard2.1` | SDK (Microsoft.NET.Sdk) |  | Autofac, Autofac.Extensions.DependencyInjection, Azure.Storage.Blobs, Microsoft.Extensions.DependencyInjection, Microsoft.Extensions.Options.ConfigurationExtensions, NuGet.Packaging, System.Formats.Asn1 | NuGet.Jobs.Common, NuGet.Services.ServiceBus, NuGet.Services.Storage | net472 retarget |
| `Validation.ContentScan.Core/Validation.ContentScan.Core.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) |  | - | NuGet.Services.ServiceBus | net472 retarget |
| `Validation.PackageSigning.Core/Validation.PackageSigning.Core.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) |  | - | Validation.Common.Job | net472 retarget |
| `Validation.PackageSigning.ProcessSignature/Validation.PackageSigning.ProcessSignature.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | NuGet.Services.Validation.Orchestrator | net472 retarget |
| `Validation.PackageSigning.RevalidateCertificate/Validation.PackageSigning.RevalidateCertificate.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | Validation.Common.Job, Validation.PackageSigning.Core | net472 retarget |
| `Validation.PackageSigning.ValidateCertificate/Validation.PackageSigning.ValidateCertificate.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | Validation.Common.Job, Validation.PackageSigning.Core | net472 retarget |
| `Validation.ScanAndSign.Core/Validation.ScanAndSign.Core.csproj` | src | C | `net472;netstandard2.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.Options | NuGet.Services.ServiceBus | net472 retarget |
| `Validation.Symbols.Core/Validation.Symbols.Core.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) |  | - | Validation.Common.Job | net472 retarget |
| `Validation.Symbols/Validation.Symbols.Job.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | System.Reflection.Metadata | NuGet.Services.Validation.Orchestrator, Validation.Symbols.Core | net472 retarget |
| `VerifyGitHubVulnerabilities/VerifyGitHubVulnerabilities.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | - | GitHubVulnerabilities2Db, NuGet.Jobs.Common | net472 retarget |
| `VerifyMicrosoftPackage/VerifyMicrosoftPackage.csproj` | src | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | Microsoft.Extensions.CommandLineUtils | NuGetGallery.Services | net472 retarget; System.Web |
| `AccountDeleter.Facts/AccountDeleter.Facts.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | AccountDeleter, NuGetGallery.Core.Facts | net472 retarget |
| `BasicSearchTests.FunctionalTests.Core/BasicSearchTests.FunctionalTests.Core.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Newtonsoft.Json, xunit, xunit.runner.visualstudio | - | net472 retarget; System.Web |
| `CatalogMetadataTests/CatalogMetadataTests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Metadata.Catalog.Monitoring | net472 retarget |
| `CatalogTests/CatalogTests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | NgTests, NuGet.Services.V3.Tests | net472 retarget |
| `GitHubVulnerabilities2Db.Facts/GitHubVulnerabilities2Db.Facts.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | GitHubVulnerabilities2Db, NuGetGallery.Core.Facts, NuGetGallery.Facts | net472 retarget |
| `GitHubVulnerabilities2v3.Facts/GitHubVulnerabilities2v3.Facts.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | GitHubVulnerabilities2V3 | net472 retarget |
| `Monitoring.PackageLag.Tests/Monitoring.PackageLag.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | Monitoring.PackageLag, TestUtil | net472 retarget |
| `NgTests/NgTests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | Ng | net472 retarget |
| `NuGet.Jobs.Catalog2Registration.Tests/NuGet.Jobs.Catalog2Registration.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | NuGet.Jobs.Catalog2Registration, NuGet.Services.V3.Tests | net472 retarget |
| `NuGet.Jobs.Common.Tests/NuGet.Jobs.Common.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | NuGet.Jobs.Common, TestUtil | net472 retarget |
| `NuGet.Jobs.GitHubIndexer.Tests/NuGet.Jobs.GitHubIndexer.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Jobs.GitHubIndexer | net472 retarget |
| `NuGet.Protocol.Catalog.Tests/NuGet.Protocol.Catalog.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | FluentAssertions, Microsoft.NET.Test.Sdk, xunit, xunit.runner.visualstudio | NuGet.Protocol.Catalog | net472 retarget |
| `NuGet.Services.AzureSearch.FunctionalTests/NuGet.Services.AzureSearch.FunctionalTests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, NuGet.Versioning, xunit, xunit.runner.visualstudio | BasicSearchTests.FunctionalTests.Core, NuGet.Services.Configuration | net472 retarget |
| `NuGet.Services.AzureSearch.Tests/NuGet.Services.AzureSearch.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | NuGet.Services.AzureSearch, NuGet.Services.V3.Tests | net472 retarget; System.Web |
| `NuGet.Services.Build.Tests/NuGet.Services.Build.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Build | net472 retarget |
| `NuGet.Services.Configuration.Tests/NuGet.Services.Configuration.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.DependencyInjection, Microsoft.Extensions.Options.ConfigurationExtensions, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Configuration, NuGet.Services.KeyVault | net472 retarget |
| `NuGet.Services.Contracts.Tests/NuGet.Services.Contracts.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | xunit, xunit.runner.visualstudio | NuGet.Services.Contracts | net472 retarget |
| `NuGet.Services.Cursor.Tests/NuGet.Services.Cursor.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Cursor, NuGet.Services.Storage | net472 retarget |
| `NuGet.Services.DatabaseMigration.Facts/NuGet.Services.DatabaseMigration.Facts.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | DatabaseMigrationTools | net472 retarget |
| `NuGet.Services.Entities.Tests/NuGet.Services.Entities.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | xunit, xunit.runner.visualstudio | NuGet.Services.Entities | net472 retarget |
| `NuGet.Services.FeatureFlags.Tests/NuGet.Services.FeatureFlags.Tests.csproj` | tests | D | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.FeatureFlags | net472 retarget |
| `NuGet.Services.KeyVault.Tests/NuGet.Services.KeyVault.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | FluentAssertions, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.KeyVault | net472 retarget |
| `NuGet.Services.Licenses.Tests/NuGet.Services.Licenses.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Licenses | net472 retarget |
| `NuGet.Services.Logging.Tests/NuGet.Services.Logging.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Contracts, NuGet.Services.Logging | net472 retarget; System.Web |
| `NuGet.Services.Messaging.Email.Tests/NuGet.Services.Messaging.Email.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Messaging, NuGet.Services.Messaging.Email | net472 retarget |
| `NuGet.Services.Messaging.Tests/NuGet.Services.Messaging.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Contracts, NuGet.Services.Messaging, NuGet.Services.ServiceBus | net472 retarget |
| `NuGet.Services.Owin.Tests/NuGet.Services.Owin.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Owin | net472 retarget |
| `NuGet.Services.Revalidate.Tests/NuGet.Services.Revalidate.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Revalidate, Tests.ContextHelpers | net472 retarget |
| `NuGet.Services.SearchService.Core.Tests/NuGet.Services.SearchService.Core.Tests.csproj` | tests | E | `net8.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.SearchService.Core | none flagged |
| `NuGet.Services.ServiceBus.Tests/NuGet.Services.ServiceBus.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Contracts, NuGet.Services.ServiceBus | net472 retarget |
| `NuGet.Services.Sql.Tests/NuGet.Services.Sql.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.KeyVault, NuGet.Services.Sql | net472 retarget |
| `NuGet.Services.Status.Tests/NuGet.Services.Status.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Status | net472 retarget |
| `NuGet.Services.Storage.Tests/NuGet.Services.Storage.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Azure.Storage.Blobs, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Storage | net472 retarget |
| `NuGet.Services.V3.Tests/NuGet.Services.V3.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Protocol.Catalog.Tests, NuGet.Services.V3 | net472 retarget |
| `NuGet.Services.Validation.Issues.Tests/NuGet.Services.Validation.Issues.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Contracts, NuGet.Services.Validation, NuGet.Services.Validation.Issues | net472 retarget |
| `NuGet.Services.Validation.Orchestrator.Tests/NuGet.Services.Validation.Orchestrator.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | NuGet.Services.Validation.Orchestrator, Tests.ContextHelpers, TestUtil | net472 retarget |
| `NuGet.Services.Validation.Tests/NuGet.Services.Validation.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Contracts, NuGet.Services.Validation | net472 retarget |
| `NuGetGallery.Core.Facts/NuGetGallery.Core.Facts.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGetGallery.Core | net472 retarget; System.Web |
| `NuGetGallery.Facts/NuGetGallery.Facts.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Moq, xunit, xunit.runner.visualstudio | NuGetGallery, NuGetGallery.Core.Facts | net472 retarget |
| `NuGetGallery.FunctionalTests.Core/NuGetGallery.FunctionalTests.Core.csproj` | tests | E | `net10.0` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Extensions.Configuration.Binder, Microsoft.Playwright.Xunit, Microsoft.Web.Xdt, NuGet.Packaging, NuGet.Protocol, NuGet.Versioning, xunit, xunit.runner.visualstudio | NuGet.Services.Configuration | ASP.NET/OWIN packages |
| `NuGetGallery.FunctionalTests/NuGetGallery.FunctionalTests.csproj` | tests | E | `net10.0` | SDK (Microsoft.NET.Sdk) |  | Aspire.Hosting.Testing, FluentLinkChecker, Microsoft.NET.Test.Sdk, NuGet.Packaging, System.ServiceModel.Syndication, xunit, xunit.runner.visualstudio | NuGetGallery.AppHost, NuGetGallery.FunctionalTests.Core | none flagged |
| `SplitLargeFiles.Tests/SplitLargeFiles.Tests.csproj` | tests | E | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | SplitLargeFiles, Validation.Symbols.Tests | net472 retarget |
| `Stats.PostProcessReports.Tests/Stats.PostProcessReports.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | Stats.PostProcessReports | net472 retarget |
| `StatusAggregator.Tests/StatusAggregator.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | StatusAggregator | net472 retarget |
| `Tests.CredentialExpiration/Tests.CredentialExpiration.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit, xunit.runner.visualstudio | Gallery.CredentialExpiration | net472 retarget |
| `Tests.Gallery.Maintenance/Tests.Gallery.Maintenance.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit, xunit.runner.visualstudio | Gallery.Maintenance | net472 retarget |
| `Tests.Stats.AggregateCdnDownloadsInGallery/Tests.Stats.AggregateCdnDownloadsInGallery.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit, xunit.runner.visualstudio | Stats.AggregateCdnDownloadsInGallery | net472 retarget |
| `Tests.Stats.AzureCdnLogs.Common/Tests.Stats.AzureCdnLogs.Common.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit, xunit.runner.visualstudio | Stats.AzureCdnLogs.Common | net472 retarget |
| `Tests.Stats.CDNLogsSanitizer/Tests.Stats.CDNLogsSanitizer.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | Stats.CDNLogsSanitizer | net472 retarget |
| `Tests.Stats.CollectAzureChinaCDNLogs/Tests.Stats.CollectAzureChinaCDNLogs.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | Stats.CollectAzureChinaCDNLogs | net472 retarget |
| `TestUtil/TestUtil.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | xunit | Tests.ContextHelpers | net472 retarget |
| `Validation.Common.Job.Tests/Validation.Common.Job.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | TestUtil | net472 retarget |
| `Validation.ContentScan.tests/Validation.ContentScan.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Validation.Orchestrator, Tests.ContextHelpers | net472 retarget |
| `Validation.PackageSigning.Core.Tests/Validation.PackageSigning.Core.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Internal.NuGet.Testing.SignedPackages, Microsoft.NET.Test.Sdk, NuGet.CommandLine, NuGet.Commands, NuGet.PackageManagement, NuGet.Resolver, System.Text.Json, xunit.runner.visualstudio | Tests.ContextHelpers, TestUtil | net472 retarget |
| `Validation.PackageSigning.Helpers/Tests.ContextHelpers.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | xunit, xunit.runner.visualstudio | NuGet.Services.Testing.Entities, Validation.PackageSigning.Core | net472 retarget |
| `Validation.PackageSigning.ProcessSignature.Tests/Validation.PackageSigning.ProcessSignature.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Internal.NuGet.Testing.SignedPackages, Microsoft.NET.Test.Sdk, SharpZipLib, xunit.runner.visualstudio | Tests.ContextHelpers, TestUtil, Validation.PackageSigning.Core.Tests, Validation.PackageSigning.ProcessSignature | net472 retarget |
| `Validation.PackageSigning.RevalidateCertificate.Tests/Validation.PackageSigning.RevalidateCertificate.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | Tests.ContextHelpers, Validation.PackageSigning.RevalidateCertificate | net472 retarget |
| `Validation.PackageSigning.ScanAndSign.Tests/Validation.PackageSigning.ScanAndSign.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, Moq, xunit, xunit.runner.visualstudio | NuGet.Services.Validation.Orchestrator, Tests.ContextHelpers | net472 retarget |
| `Validation.PackageSigning.ValidateCertificate.Tests/Validation.PackageSigning.ValidateCertificate.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.Internal.NuGet.Testing.SignedPackages, Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | Tests.ContextHelpers, TestUtil, Validation.PackageSigning.Core.Tests, Validation.PackageSigning.ValidateCertificate | net472 retarget |
| `Validation.Symbols.Core.Tests/Validation.Symbols.Core.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | TestUtil, Validation.Symbols.Core | net472 retarget |
| `Validation.Symbols.Tests/Validation.Symbols.Tests.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | Microsoft.NET.Test.Sdk, xunit.runner.visualstudio | TestUtil, Validation.Symbols.Job | net472 retarget |
| `VerifyMicrosoftPackage.Facts/VerifyMicrosoftPackage.Facts.csproj` | tests | F | `net472` | SDK (Microsoft.NET.Sdk) |  | xunit, xunit.runner.visualstudio | NuGetGallery.Core.Facts, VerifyMicrosoftPackage | net472 retarget |
| `AzureSqlConnectionTest/AzureSqlConnectionTest.csproj` | tools | C | `net472` | SDK (Microsoft.NET.Sdk) | Exe | Microsoft.Extensions.CommandLineUtils | NuGet.Services.KeyVault, NuGet.Services.Sql | net472 retarget |
