# Azure migration assessment synthesis: NuGetGallery

Target: `Any` (no agreed target). Source revision for all three scans: `8415738427c9768a275e8e32c9c583fd08c668fe` (checkout HEAD = origin/main, unchanged). No rescan and no application edits were made; evidence comes from the live graph (revision 5250) and the scan artifacts.

## Scan receipts

| Scan | Assessment | Child scan artifact | Status | Scan publication key (revision) | Enrichment | Units |
|---|---|---|---|---|---|---|
| A | assessment_01M8RYRFDRF7G11R90HYZE3V5M | art_01M8RZYAG7F7EXV17Q4YEENP8R | completed, repo done | appcat-2673A6B0A10D68AB-c54b07f703fe434a8b3558e9526a08ab (5117) | completed (5 proposals) + no_observations for 6 config files | 12/12 |
| B | assessment_01M8RZD3S78H03C6VCZ1KWV4NA | art_01M8RZMPSPVBPETZRQ3PVFE31P | completed, repo done | appcat-2673A6B0A10D68AB-e3067c4da983480ea8b0e4706a4d6ab9 (5241) | completed, azure-enrichment-9a4e09d5...bea3ce (5242), 15 proposals | 15/15 |
| C | assessment_01M8RYWPD71H4Y5ZNE1EGG8H7C | art_01M8RZNYXX9CYPKJDRM5WWVBNP | completed, repo done | appcat-2673A6B0A10D68AB-09df7787f424436488046bf004e41f9b (5180) | completed, azure-enrichment-77fc79e4...fed8c, 14 proposals | 15/15 |

The full enrichment publication keys for B and C are in their child scan artifacts named above. A's artifact records five change-set IDs and the bounded `no_observations` receipt, not full enrichment publication keys.

All three used target Any, source Solution and exact `projectPaths`; all findings are tagged Any. Every unit has partial inventory/findings coverage (analyzer's normal claim; absence is not resolution). Each assessment carries the warning "Invocation project enumeration is incomplete; absent projects were not withdrawn".

Scan B's first assessment (assessment_01M8RYSAN8TJNPGVJEE6TFN6YS) was enriched (acknowledged at revision 5186, 15 Windows VM proposals; original test report art_01M8RZ2QHRG357V9RYBM6YAHZF) and completed. It was then superseded because its landing proposals needed revision and a closed run cannot be re-enriched. A fresh assessment was requested for the same units. The older publication `appcat-...-b23a981a...` still has 15 superseded landing nodes in the graph (`VirtualMachines.Windows` workloads). The landing lens returns 30 nodes for B. Filter by publication key `...e3067c4d...`; do not sum both runs.

## Coverage map

- Expected units: A 12 + B 15 + C 15 = 42 distinct project paths. The parent text says 41; the three scan scopes sum to 42 and are disjoint. A raw count finds 38 projects with `<OutputType>Exe|WinExe` under src/ and tools/; exactly four in-scope projects lack Exe output: NuGetGallery and NuGetCDNRedirect (classic, non-SDK ASP.NET Web Application projects: `OutputType` Library and an import of `Microsoft.WebApplication.targets`, at NuGetGallery.csproj:14,2394 and NuGetCDNRedirect.csproj:12,126), NuGet.Services.SearchService.Core (the only `Microsoft.NET.Sdk.Web` project, net8.0), and Microsoft.PackageManagement.Search.Web. Search.Web is a net6.0 helper library (HostBuilderHelper.cs, StartupHelper.cs, no entry point), so it is a non-deployable unit within the expected inventory. Gallery.CredentialExpiration is OutputType Exe with Program.Main.
- Observed/published units: 42/42, with no missing and no extra units (graph assessed-unit sets equal the bound scopes for all three).
- Overlap: none between scans.
- `NuGet.Services.Metadata.Catalog.Monitoring` (net472, no `OutputType`, no `Main` entry point, has a `PackageVersion`): confirmed to be a library. It is shared context and is correctly outside every scan.
- Exclusions: libraries, tests and non-deployable shared projects are shared build context only.

## Landing (current proposals only)

- Scan A: 5 of 12 projects have proposals, all `AppService.Windows`: AccountDeleter, StatusAggregator, SearchService.Core (ASP.NET application), DatabaseMigrationTools, Gallery.Maintenance.
- Scan A has no proposal for 7 projects. The per-scan report records publisher refusals for NuGetGallery and NuGetCDNRedirect (Library output type) and Gallery.CredentialExpiration (a deployable Continuous WebJob refused with scope_mismatch; candidate AppService.Windows WebJob). NuGetGallery.AppHost, NuGetGallery.AppHost.Tools, Microsoft.PackageManagement.Search.Web and GalleryTools also have none. The NuGetGallery web app and CDN redirect are the key unresolved web workloads; Search.Web is a library with no entry point.
- Scan B: 14 `AppService.Windows` (WebJob packaging, 7 Continuous and 7 Triggered) plus Ng as `VirtualMachines.Windows` (argument-dispatched jobs, local Log.txt at src/Ng/Program.cs:170).
- Scan C: 14 of 15 `AppService.Windows`. One unit has no proposal; scan C's report indicates it is tools/AzureSqlConnectionTest (confirmed via azure.proposes edges; console waits for a key at TestRunner.cs:66-67), but confirm.
- Mixed destinations (App Service and VM) are intentional under `Any`, not a target conflict.

## Secrets

The `secrets` section returns 0 observations for A, B and C. This is not proof of no secrets. Bounded config inspection was minimal: A recorded `no_observations` for 6 config files (exact paths not retained in any receipt; 17 candidate config files are listed as unknown/uninspected in the scan-A report); B inspected 3 App.config files; C passed an explicitly empty config list.

## Limitations

- Partial analyzer coverage on all 42 units; no dependency or incident completeness certified.
- Scan A's final `assessment_report_progress` (enrichment status message) was refused because the assessment had already closed; enrichment status is carried by the test report and the graph, not the lifecycle message.
- Landing proposals are model proposals from entry-point/packaging evidence, not deployment fits; WebJob suitability (Always On, runtime limits, trigger schedules, storage guard) is not runtime-verified.
- Citations and digests were verified by each scan's validation; synthesis did not re-read them.

## Questions for migration planning

1. Hosting for the NuGetGallery web app, the CDN redirect and GalleryTools: no landing proposal exists. Planning must choose from source evidence and raise `hosting-target` via ask_user if options materially differ. Search.Web is a library, so it needs no hosting decision. Treat NuGetGallery.AppHost and NuGetGallery.AppHost.Tools as local Aspire orchestration and tooling, not production workloads, unless source proves otherwise: AppHost launches the Gallery under IIS Express (src/NuGetGallery.AppHost/Program.cs:131-133), and .github/copilot-instructions.md:133 describes it as modeling local infrastructure.
2. Ng: keep on a Windows VM or wrap each job argument as a WebJob?
3. Gallery.CredentialExpiration: it is OutputType Exe (Program.cs Main) and was refused with scope_mismatch as a Continuous WebJob; where does it actually run, and is AppService.Windows WebJob the right landing?
4. Confirm the one scan C project without a proposal (likely the SQL diagnostic) is non-deployable.
5. Not all projects are net472. The net472 workloads are NuGetGallery and NuGetCDNRedirect (`TargetFrameworkVersion` v4.7.2), and 36 of the 38 Exe projects: all of them except AppHost and AppHost.Tools, which includes tools/AzureSqlConnectionTest. The exceptions are NuGet.Services.SearchService.Core, which is net8.0 (NuGet.Services.SearchService.Core.csproj:4) and has a live AppService.Windows proposal; NuGetGallery.AppHost and NuGetGallery.AppHost.Tools, which are net10.0 (line 5 of each project file); and the Search.Web library, which is net6.0 (Microsoft.PackageManagement.Search.Web.csproj:4). The question is limited to the net472 workloads: do they stay on .NET Framework with Windows hosting (their current proposals), or are they retargeted to modern .NET? That is a planning decision, not an analyzer requirement.
