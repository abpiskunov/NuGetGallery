# Azure migration assessment results: stats, maintenance, monitoring jobs and tools

- Task: tsk_01M8RSEJ0NQ3A4PY71YJ8W12MW
- Assessment: assessment_01M8RTXPZ01AMEB10HCD5DY3DQ (completed, repository done, 21/21)
- Source revision: 8415738427c9768a275e8e32c9c583fd08c668fe (`main`; checkout unchanged, no application edits)
- Scan: source Solution, target Any, 21 exact `projectPaths`, no `path`
- AppCAT publicationKey: `appcat-F386A8B50C9025CB-8f8e984ea6284e1ba87c617291659488` (revision 4670)

## Inventory

Expected 21, observed 21, missing 0, extra 0. Exclusions: tests and all projects outside the list. All paths are under `src/`.

Executables (16, enrichment `completed`, AppService.Windows proposal): ArchivePackages, CopyAzureContainer, Gallery.CredentialExpiration, Gallery.Maintenance, PackageHash, PackageLagMonitor/Monitoring.PackageLag.csproj, SnapshotAzureBlob, SplitLargeFiles, StatusAggregator, UpdateBlobProperties, NuGet.SupportRequests.Notifications, Stats.AggregateCdnDownloadsInGallery, Stats.CDNLogsSanitizer, Stats.CollectAzureChinaCDNLogs, Stats.CreateAzureCdnWarehouseReports, Stats.PostProcessReports.

Libraries (5, no proposal, enrichment `no_observations`, 0 files inspected): NuGet.Services.Incidents, NuGet.Services.Status, NuGet.Services.Status.Table, NuGet.Services.Testing.Entities, Stats.AzureCdnLogs.Common.

## Enrichment receipts

Each enrichment call returned `published: true` against the scan publication above. The model session's full per-call enrichment keys and revisions were not retained in the graph or the artifacts available to this follow-up session (only abbreviated keys were recorded). The durable, full-length graph receipts are the changeset IDs and workload node keys below; changesets committed 2026-12-01T13:0x Z by run_01M8RTTG25DPNQ1F39BA27FDRR; graph revision at verification 4686. Workload key suffix is the sha256 after `azure.workload:abpiskunov/NuGetGallery/`.

| Project (src/) | Changeset | Workload key sha256 |
|---|---|---|
| ArchivePackages | gcs_01M8RV9DPAXN4DXMH1A7MKGXMX | ad8ab30113766bf151af3ca56df2776bf4e2ab77e018b8aec4cc9d7ba50e5f5e |
| CopyAzureContainer | gcs_01M8RV61YB3R109Z5Y4RYXN0PN | 6729df9202defd95276b2764b358d2bc9cbf796c7a75b1c713cf70ef8c392729 |
| Gallery.CredentialExpiration | gcs_01M8RVAFTTZCWF0W1ACKBAPGA8 | 9b2303d5ffacc0943a0d7b69a73b91af90202889eae56cb667c119aa3381a409 |
| Gallery.Maintenance | gcs_01M8RV75GGNGABZAD7BPSZCVMC | e0a104652be6cad60669ff728d957a42f454f244d0931e0cde61b834ace9edde |
| NuGet.SupportRequests.Notifications | gcs_01M8RVAFGXXQG36TG5V4MVFHMR | 6434d08f536b2a7a24e9795fe7f550455d5c81af6590d066d9a2191829f781d5 |
| PackageHash | gcs_01M8RV80YN260V6WFPXDZHVX0B | ab88811b630f4042049bf81ec44b9b9f60488839f2c020fdf904dc2b21d5a9a1 |
| PackageLagMonitor (Monitoring.PackageLag) | gcs_01M8RV753B7DCJ8MTE2NXYGXRY | 02d600a9638842d8131ec62af82be73e89164bd0de462d375b72a3d3383b806d |
| SnapshotAzureBlob | gcs_01M8RV7YV0B1HH1PKFTW7BAC1C | 628078a82d9372c8a0ba337f68c891fd590c5151f29fde77aa6c0fc0115afe16 |
| SplitLargeFiles | gcs_01M8RV8043CFTZS69AC5NS07V2 | 0a3b96abb85f2cb7b9162d676ce4793dfd6039df125167b69aa88eb6db4c82f5 |
| Stats.AggregateCdnDownloadsInGallery | gcs_01M8RV9EC02WJ28PJ5A088CT65 | fdcf2ef12c578a2ad8403f7876c29858d7b60444ff3b4ef3f0dc4eb1a85b4e80 |
| Stats.CDNLogsSanitizer | gcs_01M8RV9CWH9QS9D6EGSNDTP8ZM | b4483b5b3513800758935b5fecccadf750a0ff202ad722ca9b4adbc5e75d4b7e |
| Stats.CollectAzureChinaCDNLogs | gcs_01M8RV9E14KJ93FRE97NNG8S5M | d2b9a8a5753b9dcd478d2037bd9332b57f0036f8997552412cd98007442d032f |
| Stats.CreateAzureCdnWarehouseReports | gcs_01M8RV9EP3KX8C5ZSQRGTQCB76 | b88fad7f48cfe7f8715be50c5a52c960f362feddf7fdbf0b55b5c87d10943316 |
| Stats.PostProcessReports | gcs_01M8RV9BHN94TK2WV87BM6D5T7 | 5626afb39d690bd886478a0728cb2221216225079c7777e3fdebb0d0e88c6fce |
| StatusAggregator | gcs_01M8RV80MED0RHQ30741413WSC | 9bbd9427e96d42b23a9e9f7a8d27d8dd5c81479406dfe97e7ce92c3204db8c73 |
| UpdateBlobProperties | gcs_01M8RV81D4V2ZXC8BCMDKYTQSG | da5b68b11f6270abdf401861ccfd08e8deb400d606add519845f29a4994f18d0 |

Each proposal is a `finding:Azure.Landing/...` node (`core.assessment` = this assessment, `azure.source_publication` = the AppCAT key above) linked to an `azure.workload` of kind "Executable application", service AppService.Windows. Typed source references (path, kind, line, whole-file SHA-256) are stored in `azure.proposal_evidence` on each finding and were verified against the checkout by validation. Example: ArchivePackages cites `src/ArchivePackages/ArchivePackages.Program.cs` line 10.

Inspected configuration paths: no config paths were recorded in the retained evidence available here; no positive secret finding exists in the graph. This is not proof of no secrets. The five libraries inspected 0 files.

## Findings

Counts are distinct analyzer findings (rule x project) versus occurrence locations, excluding the 16 `Azure.Landing` proposal findings (which carry 32 locations).

Total: 38 distinct findings, 116 locations, all target Any.

| Category | Rules (findings per rule) | Findings | Locations |
|---|---|---|---|
| hosting | Perf.0001 (16) | 16 | 19 |
| storage | Local.0003 (4), Local.0006 (3), Local.0007 (1), Local.0012 (1), Local.0015 (1) | 10 | 28 |
| data | Database.0003 (6) | 6 | 47 |
| identity | Security.0003 (2), Security.0103 (1) | 3 | 6 |
| other | SMTP.0001 (2), HTTP.0001 (1) | 3 | 16 |

Per-location detail is in the graph (`assessment_query` lens `assessment_places`).

## Limitations

- Every unit carries the analyzer's partial inventory/findings coverage; absence of a finding is not resolution or readiness.
- Landing proposals are model-authored recommendations from bounded source facts, not deployed resources; Azure target `Any` allows mixed destinations and all 16 chose AppService.Windows.
- Assessment does not prove remediation, runtime behavior or cloud deployment.
- Full per-call enrichment keys/revisions are not retained (see Enrichment receipts); changesets above are the authoritative graph receipts.
