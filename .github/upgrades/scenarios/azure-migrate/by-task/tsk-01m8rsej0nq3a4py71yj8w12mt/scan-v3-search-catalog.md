# Azure migration assessment scan 2: V3 / search / catalog jobs

- Assessment: `assessment_01M8RSNVQ3SKAAKHC2DM1QTHKG` (target Any, source Solution, projectPaths); completed.
- Source revision (branch base): 8415738427c9768a275e8e32c9c583fd08c668fe
- AppCAT publicationKey: `appcat-F386A8B50C9025CB-569bbfbe47e54cc19c6a2a15f09050da` (revision 4538); 14/14 expected units observed, 53 findings, no missing or extra units.
- Enrichment: completed, key `azure-enrichment-e12bfe4e1e368d102a55eaec98cf10ebe8c5472f50b9cf5f3c48f919a6f3157e` (revision 4539); 6 landing proposals, 0 secrets.
- Landing proposals (AppService.Windows, net472 executables): Ng, Jobs.Auxiliary2AzureSearch, Jobs.Catalog2AzureSearch, Jobs.Catalog2Registration, Jobs.Db2AzureSearch, Jobs.GitHubIndexer.
- No proposal: Search.Web and NuGetCDNRedirect (the publisher rejected them as libraries by project evaluation; Search.Web is an ASP.NET Core net6.0 library, CDNRedirect is a classic ASP.NET MVC site with OutputType Library), and the libraries Catalog, Protocol.Catalog, AzureSearch, SearchService.Core, V3, Catalog.Monitoring. Hosting of Search.Web/CDNRedirect remains an open question.
- Config inspected: SearchService.Core appsettings.json, appsettings.Development.json, web.config; NuGetCDNRedirect Web.config, Views/Web.config, ApplicationInsights.config.
- Limitations: per-project inventory/findings coverage is partial; absence of findings or secrets is not proof of readiness.
- Process note: the first assessment lacked typed units, so `assess_appcat` returned `scope_mismatch`; it was cancelled and re-requested with the 14 unit keys.
