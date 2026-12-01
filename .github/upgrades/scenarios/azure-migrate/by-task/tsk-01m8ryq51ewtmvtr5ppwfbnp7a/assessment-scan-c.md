# Azure migration assessment: scan C (stats/utility jobs)

No application edits were made. Scanned source revision: `8415738427c9768a275e8e32c9c583fd08c668fe` (at scan time HEAD = origin/main with a clean worktree; the branch HEAD has since advanced only by commits to this handoff document).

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

### Files inspected (bounded inventory)

Config input: every enrichment project entry was submitted with an explicitly empty `configPaths` list (no tracked JSON/.config files in the selected directories at the scanned revision). No config file was read.

Proposal citations (16 typed references across 14 project declarations; read from the live landing findings, changeset `gcs_01M8RZ217FBSCYX2XWR63VMGWC`; digest = whole-file SHA-256):

| Project file | Kind | Line | sourceDigest |
|---|---|---|---|
| src/ArchivePackages/ArchivePackages.csproj | package-reference | 14 | `ab0d34437eee548f582adcbb1b33afc394b92bfe6e28b441c1bb6a687502ce87` |
| src/ArchivePackages/ArchivePackages.csproj | project-reference | 11 | `ab0d34437eee548f582adcbb1b33afc394b92bfe6e28b441c1bb6a687502ce87` |
| src/CopyAzureContainer/CopyAzureContainer.csproj | package-reference | 15 | `e026b105a005e1c215b1a90404aa313e4dd2b1987b6daee1c843896b13a0f764` |
| src/CopyAzureContainer/CopyAzureContainer.csproj | project-reference | 11 | `e026b105a005e1c215b1a90404aa313e4dd2b1987b6daee1c843896b13a0f764` |
| src/NuGet.SupportRequests.Notifications/NuGet.SupportRequests.Notifications.csproj | project-reference | 15 | `4581772cefa7722b96c5300eb7dfda834e8b7288f4e1afab397a5b0989b76e31` |
| src/PackageHash/PackageHash.csproj | project-reference | 14 | `0bf9c8a8a8cce2186edfe0fb5c79bc803abe29b3ad79bc8efe21c4db4f60feb4` |
| src/PackageLagMonitor/Monitoring.PackageLag.csproj | project-reference | 9 | `a2d648304b5de85111aaa3481c24d0c5175f163afdfcf52fba7f40cab4654076` |
| src/SnapshotAzureBlob/SnapshotAzureBlob.csproj | package-reference | 12 | `e9cf7e9701404c040343050da55456f9425fe097d6201e84896dec1d2dbe1389` |
| src/SplitLargeFiles/SplitLargeFiles.csproj | package-reference | 16 | `8b08c7573b92b9015441db492bccf8cbb6c722dd8554b6bfbb204134428b27d1` |
| src/Stats.AggregateCdnDownloadsInGallery/Stats.AggregateCdnDownloadsInGallery.csproj | project-reference | 14 | `6ca83e59637df8fffdef67ded0557bb4f044b65c26d9e1da98af905428ee1ffa` |
| src/Stats.CDNLogsSanitizer/Stats.CDNLogsSanitizer.csproj | project-reference | 14 | `94386c2bffef88d4d1de263febed7f2052d946fb5a156798624f45010f047249` |
| src/Stats.CollectAzureChinaCDNLogs/Stats.CollectAzureChinaCDNLogs.csproj | project-reference | 13 | `25254cd3bca1e3a74b617f3deef08c563f89b297e7292a9587205749675394f4` |
| src/Stats.CreateAzureCdnWarehouseReports/Stats.CreateAzureCdnWarehouseReports.csproj | project-reference | 11 | `5c87ca48e5e9b66bca0b3384de92bc322eb83b48547fe13caa85fcbaff0fbd2e` |
| src/Stats.PostProcessReports/Stats.PostProcessReports.csproj | project-reference | 12 | `1e1d2e499dc275ebcea59ab48cfa2ade32d6e15a2ce0c45c5d31bd020c6b6df8` |
| src/UpdateBlobProperties/UpdateBlobProperties.csproj | project-reference | 9 | `eec208d9e74ff39f18304dafdee362818bad2a2163ca97ef7bee3911c7ab8a4b` |
| src/VerifyMicrosoftPackage/VerifyMicrosoftPackage.csproj | project-reference | 20 | `344579e4fe639d4f13c576a68e6598c513fbc0db2db62129df3effc78616c955` |

Other recorded source reads (not proposal citations):

- tools/AzureSqlConnectionTest/AzureSqlConnectionTest.csproj and tools/AzureSqlConnectionTest/TestRunner.cs (lines 66–67) — used to decide that the diagnostic gets no landing proposal.
- src/ArchivePackages/ArchivePackages.Job.cs lines 53 and 129 — cited from graph-verified `Database.0003` finding locations, not a separate proposal input.

No other files are recorded as inspected; this inventory does not claim review of any other owned `.cs` file.

## Limitations

- Invocation-level warning carried forward from the assessment: "Invocation project enumeration is incomplete; absent projects were not withdrawn."
- All 15 projects have the analyzer's normal "incomplete inventory/findings coverage" partial claim; absence of findings is not resolution or proof of readiness.
- Assessment does not prove remediation, runtime behavior or successful deployment.
