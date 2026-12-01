# Azure migration assessment: scan C (stats/utility jobs)

No application edits were made. Source revision: `8415738427c9768a275e8e32c9c583fd08c668fe` (HEAD = origin/main, clean worktree).

## Receipts

- Assessment: `assessment_01M8RYWPD71H4Y5ZNE1EGG8H7C` (completed; NuGetGallery repository state `done`)
- Scan: target `Any`, source `Solution`, 15 `projectPaths`, no `path`
- AppCAT publication key: `appcat-2673A6B0A10D68AB-09df7787f424436488046bf004e41f9b`, revision 5180
- Enrichment: status `completed`, key `azure-enrichment-77fc79e424937dc844e45f9e25efdb32231d44250c13957bc4fb0412d80fed8c`, graph changeset `gcs_01M8RZ217FBSCYX2XWR63VMGWC`

## Expected vs observed units

Expected (15), all observed, 0 missing, 0 extra associated units:

- src/ArchivePackages/ArchivePackages.csproj
- src/CopyAzureContainer/CopyAzureContainer.csproj
- src/NuGet.SupportRequests.Notifications/NuGet.SupportRequests.Notifications.csproj
- src/PackageHash/PackageHash.csproj
- src/PackageLagMonitor/Monitoring.PackageLag.csproj
- src/SnapshotAzureBlob/SnapshotAzureBlob.csproj
- src/SplitLargeFiles/SplitLargeFiles.csproj
- src/Stats.AggregateCdnDownloadsInGallery/Stats.AggregateCdnDownloadsInGallery.csproj
- src/Stats.CDNLogsSanitizer/Stats.CDNLogsSanitizer.csproj
- src/Stats.CollectAzureChinaCDNLogs/Stats.CollectAzureChinaCDNLogs.csproj
- src/Stats.CreateAzureCdnWarehouseReports/Stats.CreateAzureCdnWarehouseReports.csproj
- src/Stats.PostProcessReports/Stats.PostProcessReports.csproj
- src/UpdateBlobProperties/UpdateBlobProperties.csproj
- src/VerifyMicrosoftPackage/VerifyMicrosoftPackage.csproj
- tools/AzureSqlConnectionTest/AzureSqlConnectionTest.csproj

Exclusions: projects assigned to scans A and B, and NuGet.Services.Metadata.Catalog.Monitoring (unassigned library candidate, owned by synthesis).

## Findings

- 36 distinct scanner findings at 127 locations (earlier progress wording of "127 findings" is corrected here: 127 is the location count). All carry target `Any`.
- Significant example: `Database.0003` at `src/ArchivePackages/ArchivePackages.Job.cs:53` and `:129`.
- Stats.PostProcessReports was observed but has no scanner finding nodes.

## Enrichment

- 14 `AppService.Windows` landing proposals (workloads linked to the original publication), 16 typed source references verified against path, line and SHA-256 digest.
- No landing proposal for tools/AzureSqlConnectionTest: it is an interactive SQL diagnostic that waits for a key at exit (`TestRunner.cs:66-67`), so it is not a deployable service.
- 0 secrets observed. No tracked JSON/.config files exist in the selected project directories; generated build outputs were excluded. Zero observed secrets does not prove absence of secrets.

## Limitations

- All 15 projects have the analyzer's normal "incomplete inventory/findings coverage" partial claim; absence of findings is not resolution or proof of readiness.
- Assessment does not prove remediation, runtime behavior or successful deployment.
