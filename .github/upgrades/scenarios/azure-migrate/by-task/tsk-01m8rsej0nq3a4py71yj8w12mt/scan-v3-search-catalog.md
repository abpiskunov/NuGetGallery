# Azure migration assessment scan 2: V3 / search / catalog jobs

## Scope and receipts

- Assessment: `assessment_01M8RT4N4N0Y8Q380H8B4KTPCF` (target `Any`, source `Solution`, 14 `projectPaths`). It replaces `assessment_01M8RSNVQ3SKAAKHC2DM1QTHKG`, which was completed before its enrichment was corrected; a closed assessment cannot be enriched, so a fresh one was requested for the same 14 units and rescanned.
- Source revision (branch base): `8415738427c9768a275e8e32c9c583fd08c668fe`.
- AppCAT publicationKey: `appcat-F386A8B50C9025CB-b35ed6c14923434b95c217ab02f4487e` (revision 4583).
- Enrichment: completed, key `azure-enrichment-cdd7fb6ff1a2be31f85f001ca29682118adbb51b3f0febc9391d583b3a2a18a3` (revision 4584); 7 landing proposals, 0 secrets.
- Expected 14 units, observed 14, none missing, none extra. Per-project inventory and findings coverage is `partial` for all 14 (the analyzer's normal claim); it is not readiness evidence.

## What each count measures

- 53: analyzer incidents counted in the `assess_appcat` receipt (before graph deduplication).
- 24 `finding` nodes in the live graph: 17 analyzer findings (`assessor = appcat`, one per rule per project) plus 7 `Azure.Landing` evidence findings written by enrichment (one per landing proposal).
- 72 `finding.at` edges at graph revision 4606: 50 on the 17 analyzer findings and 22 on the 7 landing findings. These collapse to 70 distinct finding/file/line places (48 analyzer + 22 landing) because Security.0103 has two column-level edges on each of `src/Ng/CommandHelpers.cs:115` and `:116`. Of the 22 landing places, 6 are stale citations left by the superseded publication (see "Composed landing view" below), so 16 belong to the current enrichment. 9 of the 14 projects are affected by at least one finding.
- 17 analyzer findings by severity: 1 required, 6 potential, 10 optional. The 7 landing findings are optional and asserted, not analyzer output.

## Significant analyzer rules (live graph)

Places are `path:line` from the live `finding.at` edges of `assessment_01M8RT4N4N0Y8Q380H8B4KTPCF`. Two findings are file-level with no source line (marked "no line"); they are kept as findings but have no navigable place.

| Rule | Category | Severity | Project | Places |
|---|---|---|---|---|
| Local.0004 Logging to local or network paths | storage | required | Ng | `src/Ng/Program.cs:170` (Serilog `File` sink) |
| Security.0103 Certificate management dependency | identity | potential | Ng | `src/Ng/CommandHelpers.cs:115` (x2), `:116` (x2), `:120` (X509 store / `X509Certificate2`) |
| HTTP.0001 External resources via HTTP | other | potential | Ng | `src/Ng/Jobs/Catalog2IconJob.cs:56`, `src/Ng/Jobs/Db2CatalogJob.cs:304` |
| Local.0003 Local or network IO | storage | potential | Ng | `src/Ng/Jobs/LightningJob.cs:229`, `:231`, `:243`, `:315`, `:333`, `:334`, `:416`, `:437`, `:489` |
| Local.0003 Local or network IO | storage | potential | GitHubIndexer | `src/NuGet.Jobs.GitHubIndexer/ReposIndexer.cs:25` (`Path.GetTempPath`), `:81`, `:82`; `DirectoryHelper.cs:34`, `:44`, `:88`, `:133`; `DiskRepositoriesCache.cs:29`, `:42`, `:49`; `FetchedRepo.cs:39`, `:81`, `:104`, `:136`; `CheckedOutFile.cs:22` |
| Local.0006 Hardcoded URLs | storage | potential | Catalog2Registration | `src/NuGet.Jobs.Catalog2Registration/Schema/JsonLdConstants.cs:26`, `:37`, `:38`, `:39`, `:103`, `:104` (`http://` JSON-LD schema URIs) |
| Configuration.0003 Local application configuration | config | potential | SearchService.Core | no line (file-level) |
| Local.0012 Local process start | storage | optional | GitHubIndexer | `src/NuGet.Jobs.GitHubIndexer/DirectoryHelper.cs:117` (`ProcessStartInfo`), `:128` (`Process`) |
| Logging.0102 Serilog framework | logging | optional | Ng | `src/Ng/Program.cs:169`, `:174` |
| Perf.0001 Synchronous API usage | hosting | optional | Ng | `src/Ng/Program.cs:35`, `src/Ng/Jobs/LightningJob.cs:477` |
| Perf.0001 Synchronous API usage | hosting | optional | Search.Web | `src/Microsoft.PackageManagement.Search.Web/StartupHelper.cs:39` (`Task.Wait`) |
| Perf.0001 Synchronous API usage | hosting | optional | Auxiliary2AzureSearch, Catalog2AzureSearch, Catalog2Registration, Db2AzureSearch, GitHubIndexer | `src/<project>/Program.cs:11` in each (`GetAwaiter().GetResult()` in `Main`) |
| Scale.0001 Static content | hosting | optional | NuGetCDNRedirect | no line (file-level) |

## Landing proposals (all AppService.Windows, `Any` scan allows mixed services)

- Ng, Auxiliary2AzureSearch, Catalog2AzureSearch, Catalog2Registration, Db2AzureSearch, GitHubIndexer: net472 `OutputType` Exe; cited `Program.cs` entry points (job runner `Main`) in each project. They are run-to-completion or looping jobs, so a continuous or triggered WebJob on App Service is the best fit; the hosting model is a decision for planning, not settled here.
- NuGet.Services.SearchService.Core: `Microsoft.NET.Sdk.Web`, net8.0, `Program.cs` lines 14 and 18 build and run the ASP.NET Core web host with `UseStartup`. It is a deployable web app, not a library; the earlier report was wrong.

Current typed citations (9, all from enrichment changeset `gcs_01M8RTAQ8QRK1FHCX3E2GP98D9`): `src/Ng/Ng.csproj:13` (project-reference), `src/Ng/Program.cs:35`, `src/<job>/Program.cs:11` for each of the five `NuGet.Jobs.*` projects, and `src/NuGet.Services.SearchService.Core/Program.cs:14`, `:18`. Each landing finding also has one untyped project-file place (`.csproj:4`, or `:1` for SearchService.Core).

## Composed landing view: 13 workload nodes, 7 current

The composed landing view returns 13 `azure.workload` nodes, not 7. The superseded assessment `assessment_01M8RSNVQ3SKAAKHC2DM1QTHKG` published its own enrichment (changeset `gcs_01M8RSVE0MERGKX942DPHW8R11`, `azure.source_publication` `appcat-F386A8B50C9025CB-569bbfbe47e54cc19c6a2a15f09050da`) for the six job projects. The finding keys (`finding:Azure.Landing/<project>`) are shared, so those six findings now carry two `azure.proposes` links each: one stale workload from the old publication and one current workload from `appcat-F386A8B50C9025CB-b35ed6c14923434b95c217ab02f4487e`. SearchService.Core had no proposal in the superseded publication, so it has only the current link. The stale links also leave six stale `finding.at` citations (`src/Ng/Program.cs:33` and `src/<job>/Program.cs:8`).

Only the 7 workloads whose `azure.source_publication` is `...b35ed6c14923434b95c217ab02f4487e` are this assessment's proposals. Both sets propose `AppService.Windows` for the six jobs, so the stale links do not conflict, but consumers (synthesis, planning) should filter by that publication key rather than counting workload nodes.

## Gaps

- NuGetCDNRedirect: a classic ASP.NET MVC 5 application on .NET Framework 4.7.2 (`Global.asax.cs` lines 11-15 `Application_Start` registers areas, filters and routes; `Microsoft.AspNet.Mvc` package reference at csproj line 102). Best-fit service is App Service (Windows), as it needs System.Web/IIS. The publisher refused a proposal because its project file declares `OutputType` Library and has no Web SDK, so no `azure.workload` proposal is recorded in the graph. This is a publication gap, not evidence that it is not deployable.
- Microsoft.PackageManagement.Search.Web: an ASP.NET Core library referenced by SearchService.Core; no proposal.
- No proposal for libraries Catalog, Protocol.Catalog, AzureSearch, V3 and Catalog.Monitoring.

## Enrichment inspection manifest

Projects inspected (8): Ng, Auxiliary2AzureSearch, Catalog2AzureSearch, Catalog2Registration, Db2AzureSearch, GitHubIndexer, SearchService.Core, NuGetCDNRedirect.

Files inspected (13), as returned by the publisher:

- `src/Ng/Program.cs`, `src/NuGet.Jobs.Auxiliary2AzureSearch/Program.cs`, `src/NuGet.Jobs.Catalog2AzureSearch/Program.cs`, `src/NuGet.Jobs.Catalog2Registration/Program.cs`, `src/NuGet.Jobs.Db2AzureSearch/Program.cs`, `src/NuGet.Jobs.GitHubIndexer/Program.cs`, `src/NuGet.Services.SearchService.Core/Program.cs`
- `src/NuGet.Services.SearchService.Core/appsettings.json`, `appsettings.Development.json`, `web.config`
- `src/NuGetCDNRedirect/Web.config`, `Views/Web.config`, `ApplicationInsights.config`

Exclusions: the other six projects were not submitted (libraries and the unproposed Search.Web). The job projects and Search.Web have no project-owned JSON or `.config` files. These tracked configuration files were not inspected: `src/NuGet.Services.SearchService.Core/Properties/launchSettings.json`, `src/NuGetCDNRedirect/Web.Debug.config`, `src/NuGetCDNRedirect/Web.Release.config` (the publisher refuses non-standard paths; the transforms were dropped) and `src/NuGetCDNRedirect/Connected Services/Application Insights/ConnectedService.json` (not submitted). Their secret status is unknown. 0 secrets means none observed in the inspected files, not that none exist.

## Limitations

- Coverage is partial per project; absence of findings or secrets is not proof of readiness.
- The CLI report omits its version and source revision; revision evidence is the branch base above.
- Restore/build may traverse ProjectReferences beyond the 14 selected roots; only the 14 are assessed.
