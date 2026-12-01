# NuGetGallery Azure migration: scope investigation

- Intent: migration (assessment first). No explicit Azure target agreed, so the assessment uses target `Any`, with per-project service proposals from enrichment.
- Source: `NuGetGallery.sln` has 31 non-test .NET projects. The main app `src/NuGetGallery` is a .NET Framework 4.7.2 ASP.NET MVC web app (classic csproj, library output). The other projects are net472 or net472/netstandard2.1 libraries and console tools.
- Sizing: one solution and one build context. The 31 projects are a single affordable batch, so use one assessment Task with `projectPaths`, not a Stage.
- Exclusions: test projects, `NuGet.Jobs.sln` (separate job services), and the functional-test and `NuGet.Server.Common` solutions.
- Existing deploy assets: only CI pipelines (`.pipelines/`, `.github/workflows`); no IaC, Docker or cscfg files at depth 3.
- Open: hosting target (net472 on Windows points to App Service Windows, unconfirmed); whether Jobs are in scope.
