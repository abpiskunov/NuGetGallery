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

Each `completed` call returned `published: true`, `outcome: acknowledged`, `landing: 1`, `secrets: 0`, `sourcePublicationKey` = the AppCAT key above and `assessmentId` = this assessment. Original acknowledged receipts (publication key, graph revision, changeset) were recovered from the execution session's tool results and match the live graph changesets. Workload node key = `azure.workload:abpiskunov/NuGetGallery/<sha256>`.

| Project (src/) | Enrichment publicationKey | Revision | Changeset | Inspected files | Workload key sha256 |
|---|---|---|---|---|---|
| CopyAzureContainer | azure-enrichment-6a1164ed55716700cb21bc8b33c18a5f30b17fb10c0f2136badf44c7701106ec | 4671 | gcs_01M8RV61YB3R109Z5Y4RYXN0PN | Program.cs | 6729df9202defd95276b2764b358d2bc9cbf796c7a75b1c713cf70ef8c392729 |
| PackageLagMonitor (Monitoring.PackageLag) | azure-enrichment-e83be85a4e89b75d8cf0c0d3590e98a333487d64c83b0c29b2b5f1eec8078fb8 | 4672 | gcs_01M8RV753B7DCJ8MTE2NXYGXRY | Program.cs | 02d600a9638842d8131ec62af82be73e89164bd0de462d375b72a3d3383b806d |
| Gallery.Maintenance | azure-enrichment-1076188a27a7e2a15f27db5afcbc94241959910b05b5ae5599c5241b96642e2f | 4673 | gcs_01M8RV75GGNGABZAD7BPSZCVMC | Program.cs | e0a104652be6cad60669ff728d957a42f454f244d0931e0cde61b834ace9edde |
| SnapshotAzureBlob | azure-enrichment-60a29a2974cd1da178aebba9a526fe585fca82fb419cc65e739d30e3d08e12d8 | 4674 | gcs_01M8RV7YV0B1HH1PKFTW7BAC1C | Program.cs | 628078a82d9372c8a0ba337f68c891fd590c5151f29fde77aa6c0fc0115afe16 |
| SplitLargeFiles | azure-enrichment-c34d9c7c67803d4b3f6fe28a2e545a3c4fedb5484bd1729a9e8d70f081801078 | 4675 | gcs_01M8RV8043CFTZS69AC5NS07V2 | Program.cs | 0a3b96abb85f2cb7b9162d676ce4793dfd6039df125167b69aa88eb6db4c82f5 |
| StatusAggregator | azure-enrichment-ee3a2ab59efb4c95fc97a200fcfacff142182b83efe1cf82573b9cc446840e13 | 4676 | gcs_01M8RV80MED0RHQ30741413WSC | Program.cs | 9bbd9427e96d42b23a9e9f7a8d27d8dd5c81479406dfe97e7ce92c3204db8c73 |
| PackageHash | azure-enrichment-d1908acb891fc2f0e6e7ee2d524ca2fa5f1b78c5b67d20b8dbe643049e47cb43 | 4677 | gcs_01M8RV80YN260V6WFPXDZHVX0B | Program.cs | ab88811b630f4042049bf81ec44b9b9f60488839f2c020fdf904dc2b21d5a9a1 |
| UpdateBlobProperties | azure-enrichment-ee106b0ba2d067433f4f26a083fe3114699de1097392d574d316d9188925777c | 4678 | gcs_01M8RV81D4V2ZXC8BCMDKYTQSG | Program.cs | da5b68b11f6270abdf401861ccfd08e8deb400d606add519845f29a4994f18d0 |
| Stats.PostProcessReports | azure-enrichment-62404c7a03f41d2d1358966b48e40aa6b7e9dfd900afa8e7767ef01b2d12a0cb | 4679 | gcs_01M8RV9BHN94TK2WV87BM6D5T7 | Program.cs | 5626afb39d690bd886478a0728cb2221216225079c7777e3fdebb0d0e88c6fce |
| Stats.CDNLogsSanitizer | azure-enrichment-5ae74f92a3e7438b638b041ab2b8b38b37e579d8e30d3b44f947d850baef9dd4 | 4680 | gcs_01M8RV9CWH9QS9D6EGSNDTP8ZM | Program.cs | b4483b5b3513800758935b5fecccadf750a0ff202ad722ca9b4adbc5e75d4b7e |
| ArchivePackages | azure-enrichment-27ab2c279993a131e24d747dd0b6dc470209ce6549df11770bae06163f4bb885 | 4681 | gcs_01M8RV9DPAXN4DXMH1A7MKGXMX | ArchivePackages.Program.cs | ad8ab30113766bf151af3ca56df2776bf4e2ab77e018b8aec4cc9d7ba50e5f5e |
| Stats.CollectAzureChinaCDNLogs | azure-enrichment-1f295db8a8447dd1d75248d7846543b1e0cc18fc04ecf90f77f22428f805a484 | 4682 | gcs_01M8RV9E14KJ93FRE97NNG8S5M | Program.cs | d2b9a8a5753b9dcd478d2037bd9332b57f0036f8997552412cd98007442d032f |
| Stats.AggregateCdnDownloadsInGallery | azure-enrichment-87fc7c9e5f262304028a13050074fe8853b5c1343a721e8ef273dbc30fe3341e | 4683 | gcs_01M8RV9EC02WJ28PJ5A088CT65 | Program.cs | fdcf2ef12c578a2ad8403f7876c29858d7b60444ff3b4ef3f0dc4eb1a85b4e80 |
| Stats.CreateAzureCdnWarehouseReports | azure-enrichment-66d19e4f212e95209523619c62da0262bb95eccf8fb788877a69ce80a006f05d | 4684 | gcs_01M8RV9EP3KX8C5ZSQRGTQCB76 | Program.cs | b88fad7f48cfe7f8715be50c5a52c960f362feddf7fdbf0b55b5c87d10943316 |
| NuGet.SupportRequests.Notifications | azure-enrichment-c2db7776f59ea8d740786bb1039bd70235e05101dbfd3f6fd6b431065b6c4b2b | 4685 | gcs_01M8RVAFGXXQG36TG5V4MVFHMR | (none; project-reference evidence) | 6434d08f536b2a7a24e9795fe7f550455d5c81af6590d066d9a2191829f781d5 |
| Gallery.CredentialExpiration | azure-enrichment-b9c3861adb35c5c9dd157f82ccb67389621efd7e73e5402ca75ef84cfcb3f0ca | 4686 | gcs_01M8RVAFTTZCWF0W1ACKBAPGA8 | (none; project-reference evidence) | 9b2303d5ffacc0943a0d7b69a73b91af90202889eae56cb667c119aa3381a409 |

Revisions are graph revision numbers (full revision string `<n>:sha256:e8d236f1...:sha256:...`). The five libraries were sent in one call that returned `status: no_observations` (no publication key, `landing: 0`, `secrets: 0`, 0 inspected files).

Earlier calls in the same session were refused with `status: failed`, `errorCode: scope_mismatch` (a combined 21-project call, a 14-project call, and single-project retries for Gallery.CredentialExpiration and NuGet.SupportRequests.Notifications) and published nothing; each project was then enriched by the successful call above.

Each proposal is a `finding:Azure.Landing/...` node (`core.assessment` = this assessment, `azure.source_publication` = the AppCAT key above) linked to an `azure.workload` of kind "Executable application", service AppService.Windows. Typed source references (path, kind, line, whole-file SHA-256) are stored in `azure.proposal_evidence` on each finding. Example: ArchivePackages cites `src/ArchivePackages/ArchivePackages.Program.cs` line 10.

### Configuration inventory

- Original calls: every enrichment call (all 16 executables and the 5-library call) passed `configPaths: []` for each project.
- Bounded check: `git ls-tree` at 8415738427c9768a275e8e32c9c583fd08c668fe finds no tracked `.config` or `.json` files under any of the 21 project directories, so no config path was omitted.
- No positive secret observation was published (`secrets: 0` on every call). This is not proof of no secrets: configuration supplied outside these directories (shared job settings, deployment-time values) was not inspected.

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

### Finding locations

All 116 locations, from live `finding.at` edges (graph revision 4686); each file exists at the assessed revision and each line is within the file. Snippets omitted.

| Rule | Category | Project (src/) | Locations (repository-relative file:line) |
|---|---|---|---|
| HTTP.0001 | other | PackageLagMonitor | `src/PackageLagMonitor/HttpWrappers/HttpClientWrapper.cs`:12, `src/PackageLagMonitor/HttpWrappers/HttpClientWrapper.cs`:14, `src/PackageLagMonitor/Job.cs`:50, `src/PackageLagMonitor/Job.cs`:51 |
| SMTP.0001 | other | Gallery.CredentialExpiration | `src/Gallery.CredentialExpiration/CredentialExpirationEmailBuilder.cs`:17, `src/Gallery.CredentialExpiration/CredentialExpirationEmailBuilder.cs`:47, `src/Gallery.CredentialExpiration/CredentialExpirationEmailBuilder.cs`:53, `src/Gallery.CredentialExpiration/CredentialExpirationEmailBuilder.cs`:58, `src/Gallery.CredentialExpiration/CredentialExpirationEmailBuilder.cs`:63, `src/Gallery.CredentialExpiration/Job.cs`:38, `src/Gallery.CredentialExpiration/Job.cs`:57 |
| SMTP.0001 | other | NuGet.SupportRequests.Notifications | `src/NuGet.SupportRequests.Notifications/SupportRequestNotificationEmailBuilder.cs`:21, `src/NuGet.SupportRequests.Notifications/SupportRequestNotificationEmailBuilder.cs`:25, `src/NuGet.SupportRequests.Notifications/SupportRequestNotificationEmailBuilder.cs`:26, `src/NuGet.SupportRequests.Notifications/SupportRequestNotificationEmailBuilder.cs`:28 |
| Database.0003 | data | ArchivePackages | `src/ArchivePackages/ArchivePackages.Job.cs`:53, `src/ArchivePackages/ArchivePackages.Job.cs`:129 |
| Database.0003 | data | Gallery.CredentialExpiration | `src/Gallery.CredentialExpiration/GalleryCredentialExpiration.cs`:62 |
| Database.0003 | data | Gallery.Maintenance | `src/Gallery.Maintenance/DeleteExpiredApiKeysTask.cs`:44, `src/Gallery.Maintenance/DeleteExpiredApiKeysTask.cs`:71, `src/Gallery.Maintenance/DeleteExpiredApiKeysTask.cs`:72, `src/Gallery.Maintenance/DeleteExpiredApiKeysTask.cs`:73, `src/Gallery.Maintenance/DeleteExpiredApiKeysTask.cs`:76 |
| Database.0003 | data | NuGet.SupportRequests.Notifications | `src/NuGet.SupportRequests.Notifications/ScheduledTaskFactory.cs`:18, `src/NuGet.SupportRequests.Notifications/ScheduledTaskFactory.cs`:43, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:21, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:25, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:41, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:43, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:50, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:58, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:60, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:83, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:125, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:134, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:138, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:152, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:165, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:173, `src/NuGet.SupportRequests.Notifications/SupportRequestRepository.cs`:187, `src/NuGet.SupportRequests.Notifications/Tasks/SupportRequestsNotificationScheduledTask.cs`:26, `src/NuGet.SupportRequests.Notifications/Tasks/WeeklySummaryNotificationTask.cs`:26, `src/NuGet.SupportRequests.Notifications/Tasks/WeeklySummaryNotificationTask.cs`:45 |
| Database.0003 | data | Stats.AggregateCdnDownloadsInGallery | `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:93, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:141, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:146, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:156, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:159, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:236, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:253, `src/Stats.AggregateCdnDownloadsInGallery/AggregateCdnDownloadsJob.cs`:307 |
| Database.0003 | data | Stats.CreateAzureCdnWarehouseReports | `src/Stats.CreateAzureCdnWarehouseReports/GalleryTotalsReport.cs`:27, `src/Stats.CreateAzureCdnWarehouseReports/GalleryTotalsReport.cs`:42, `src/Stats.CreateAzureCdnWarehouseReports/GalleryTotalsReport.cs`:43, `src/Stats.CreateAzureCdnWarehouseReports/ReportBase.cs`:21, `src/Stats.CreateAzureCdnWarehouseReports/ReportBase.cs`:28 |
| Perf.0001 | hosting | ArchivePackages | `src/ArchivePackages/ArchivePackages.Program.cs`:13 |
| Perf.0001 | hosting | CopyAzureContainer | `src/CopyAzureContainer/Program.cs`:13 |
| Perf.0001 | hosting | Gallery.CredentialExpiration | `src/Gallery.CredentialExpiration/Program.cs`:13 |
| Perf.0001 | hosting | Gallery.Maintenance | `src/Gallery.Maintenance/Program.cs`:13 |
| Perf.0001 | hosting | NuGet.SupportRequests.Notifications | `src/NuGet.SupportRequests.Notifications/Program.cs`:13 |
| Perf.0001 | hosting | PackageHash | `src/PackageHash/Program.cs`:13 |
| Perf.0001 | hosting | PackageLagMonitor | `src/PackageLagMonitor/Program.cs`:11 |
| Perf.0001 | hosting | SnapshotAzureBlob | `src/SnapshotAzureBlob/Program.cs`:13 |
| Perf.0001 | hosting | SplitLargeFiles | `src/SplitLargeFiles/FileProperties.cs`:52, `src/SplitLargeFiles/Program.cs`:24 |
| Perf.0001 | hosting | Stats.AggregateCdnDownloadsInGallery | `src/Stats.AggregateCdnDownloadsInGallery/Program.cs`:13 |
| Perf.0001 | hosting | Stats.AzureCdnLogs.Common | `src/Stats.AzureCdnLogs.Common/Collect/AzureStatsLogSource.cs`:323, `src/Stats.AzureCdnLogs.Common/Collect/Collector.cs`:88, `src/Stats.AzureCdnLogs.Common/Collect/TaskExtensions.cs`:30 |
| Perf.0001 | hosting | Stats.CDNLogsSanitizer | `src/Stats.CDNLogsSanitizer/Program.cs`:13 |
| Perf.0001 | hosting | Stats.CollectAzureChinaCDNLogs | `src/Stats.CollectAzureChinaCDNLogs/Program.cs`:13 |
| Perf.0001 | hosting | Stats.CreateAzureCdnWarehouseReports | `src/Stats.CreateAzureCdnWarehouseReports/Program.cs`:13 |
| Perf.0001 | hosting | StatusAggregator | `src/StatusAggregator/Program.cs`:13 |
| Perf.0001 | hosting | UpdateBlobProperties | `src/UpdateBlobProperties/Program.cs`:13 |
| Security.0003 | identity | SplitLargeFiles | `src/SplitLargeFiles/Program.cs`:43 |
| Security.0003 | identity | StatusAggregator | `src/StatusAggregator/Job.cs`:351 |
| Security.0103 | identity | StatusAggregator | `src/StatusAggregator/Job.cs`:338, `src/StatusAggregator/Job.cs`:343, `src/StatusAggregator/Job.cs`:354, `src/StatusAggregator/Job.cs`:361 |
| Local.0003 | storage | CopyAzureContainer | `src/CopyAzureContainer/CopyAzureContainerJob.cs`:96, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:210, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:212, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:214 |
| Local.0003 | storage | PackageHash | `src/PackageHash/Job.cs`:132, `src/PackageHash/ResultRecorder.cs`:23 |
| Local.0003 | storage | SplitLargeFiles | `src/SplitLargeFiles/FileProperties.cs`:31, `src/SplitLargeFiles/Program.cs`:65, `src/SplitLargeFiles/Program.cs`:99, `src/SplitLargeFiles/Program.cs`:153, `src/SplitLargeFiles/Program.cs`:159, `src/SplitLargeFiles/Program.cs`:258 |
| Local.0003 | storage | UpdateBlobProperties | `src/UpdateBlobProperties/Job.cs`:60 |
| Local.0006 | storage | NuGet.SupportRequests.Notifications | `src/NuGet.SupportRequests.Notifications/Templates/HtmlSnippets.cs`:15 |
| Local.0006 | storage | PackageHash | `src/PackageHash/Job.cs`:129 |
| Local.0006 | storage | UpdateBlobProperties | `src/UpdateBlobProperties/Job.cs`:57 |
| Local.0007 | storage | CopyAzureContainer | `src/CopyAzureContainer/CopyAzureContainerJob.cs`:97, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:98 |
| Local.0012 | storage | CopyAzureContainer | `src/CopyAzureContainer/CopyAzureContainerJob.cs`:132, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:137, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:152, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:163, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:185, `src/CopyAzureContainer/CopyAzureContainerJob.cs`:189 |
| Local.0015 | storage | ArchivePackages | `src/ArchivePackages/JobEventSource.cs`:9 |


## Limitations

- Every unit carries the analyzer's partial inventory/findings coverage; absence of a finding is not resolution or readiness.
- Landing proposals are model-authored recommendations from bounded source facts, not deployed resources; Azure target `Any` allows mixed destinations and all 16 chose AppService.Windows.
- Assessment does not prove remediation, runtime behavior or cloud deployment.
