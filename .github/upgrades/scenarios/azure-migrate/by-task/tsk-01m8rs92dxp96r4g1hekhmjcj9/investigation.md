# NuGetGallery – Azure migration investigation (scope sizing)

Base commit: 8415738427c9768a275e8e32c9c583fd08c668fe. Evidence is structural (solution/csproj reads), not evaluated MSBuild.

- Repo has ~80 src and ~62 test csproj. `NuGetGallery.sln` (~30 projects: Gallery web app v4.7.2 ASP.NET MVC, Core, Services, Entities, DatabaseMigrationTools, AccountDeleter, GitHubVulnerabilities2Db, tools) and `NuGet.Jobs.sln` (~90 projects: V3/Azure Search/Catalog, Validation, Statistics, Gallery maintenance, Monitoring jobs).
- Too large and heterogeneous for one scan: split into an assessment Stage (bounded scans + synthesis), then a migration planning stage depending on it.
- Target: none agreed; use analyzer target `Any`, then per-project service proposals.
- Intent: full migration (assessment first). Tests excluded from scan ownership.
- Proposed scan regions (assessment stage to confirm disjoint project lists): (1) Gallery web + shared libs, (2) V3/search/catalog jobs, (3) validation jobs, (4) stats/gallery-maintenance/monitoring jobs/tools.
