# NuGetGallery .NET 10 assessment coverage

- Assessed commit: `8415738427c9768a275e8e32c9c583fd08c668fe` (main), target `net10.0`.
- Assessment: `assessment_01M9M73Z498D15QE0VSZM1R6X3` (scan of all 143 projects; supersedes `assessment_01M9M6JWRSFBYMAJ4QH4RENQGQ`, which ran before restore and left code analysis partial).
- Projects: 143 accounted once each; 137 fully analyzed, 6 with partial code analysis (compile/restore gaps): `src/NuGetGallery.AppHost`, `src/NuGetGallery.AppHost.Tools`, `tests/BasicSearchTests.FunctionalTests.Core`, `tests/NuGet.Services.AzureSearch.FunctionalTests`, `tests/NuGetGallery.FunctionalTests`, `tests/NuGetGallery.FunctionalTests.Core`.
- Resolved projects outside the picked scope: none. `src/Stats.Warehouse/Stats.Warehouse.sqlproj` (SSDT) is not a .NET project and is not counted.
- Index: [assessment.md](../../assessment.md).
