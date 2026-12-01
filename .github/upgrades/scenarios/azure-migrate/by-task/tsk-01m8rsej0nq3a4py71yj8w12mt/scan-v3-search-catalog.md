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
- 72 places: source locations across all 24 nodes, including the landing citations. 9 of the 14 projects are affected by at least one finding.
- 17 analyzer findings by severity: 1 required, 6 potential, 10 optional. The 7 landing findings are optional and asserted, not analyzer output.

## Significant analyzer rules (live graph)

| Rule | Category | Severity | Projects (places) |
|---|---|---|---|
| Local.0004 Logging to local or network paths | storage | required | Ng (1) |
| Security.0103 Certificate management dependency | identity | potential | Ng (5) |
| HTTP.0001 External resources via HTTP | other | potential | Ng (2) |
| Local.0003 Local or network IO | storage | potential | GitHubIndexer (15), Ng (9) |
| Local.0006 Hardcoded URLs | storage | potential | Catalog2Registration (6) |
| Configuration.0003 Local application configuration | config | potential | SearchService.Core (0, file-level, no line) |
| Local.0012 Local process start | storage | optional | GitHubIndexer (2) |
| Logging.0102 Serilog framework | logging | optional | Ng (2) |
| Perf.0001 Synchronous API usage | hosting | optional | Ng (2); Search.Web, Auxiliary2AzureSearch, Catalog2AzureSearch, Catalog2Registration, Db2AzureSearch, GitHubIndexer (1 each) |
| Scale.0001 Static content | hosting | optional | NuGetCDNRedirect (0, file-level) |

## Landing proposals (all AppService.Windows, `Any` scan allows mixed services)

- Ng, Auxiliary2AzureSearch, Catalog2AzureSearch, Catalog2Registration, Db2AzureSearch, GitHubIndexer: net472 `OutputType` Exe; cited `Program.cs` entry points (job runner `Main`) in each project. They are run-to-completion or looping jobs, so a continuous or triggered WebJob on App Service is the best fit; the hosting model is a decision for planning, not settled here.
- NuGet.Services.SearchService.Core: `Microsoft.NET.Sdk.Web`, net8.0, `Program.cs` lines 14 and 18 build and run the ASP.NET Core web host with `UseStartup`. It is a deployable web app, not a library; the earlier report was wrong.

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

Exclusions: the other six projects were not submitted (libraries and the unproposed Search.Web). The job projects and Search.Web have no project-owned JSON or `.config` files. `SearchService.Core/Properties/launchSettings.json` and `NuGetCDNRedirect` `Web.Debug.config`/`Web.Release.config` were not inspected (the publisher refuses non-standard paths; the transforms were dropped). 0 secrets means none observed in the inspected files, not that none exist.

## Limitations

- Coverage is partial per project; absence of findings or secrets is not proof of readiness.
- The CLI report omits its version and source revision; revision evidence is the branch base above.
- Restore/build may traverse ProjectReferences beyond the 14 selected roots; only the 14 are assessed.
