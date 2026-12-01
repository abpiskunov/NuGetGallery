# Azure migration plan: NuGetGallery

Planning stage `tsk_01M8RWB1WGN70NFVFPZCW9WCVJ`. Source revision `8415738427c9768a275e8e32c9c583fd08c668fe` (`main`).

## Inputs

- Azure migration assessment `assessment_01M8RWEG8S177S6MQFJYPT0ZWJ` (task `tsk_01M8RWB1WGN70NFVFPZCW9WCVH`): completed, target `Any`, 31/31 non-test `NuGetGallery.sln` projects published (AppCAT rev 4769), enrichment completed (rev 4770, 7 Windows WebJob landing proposals, 0 positive secret observations in 5 inspected config files). Report: `by-task/tsk-01m8rwb1wgn70nfvfpzcw9wcvh/assessment-report.md` on the assessment branch.
- Merged prior work: `docs/AppServiceSettings.md` and `src/NuGetGallery/Web.AppService.config` (PR #4), additive-only schema gate (PR #5), job guard (PR #6), WebJob packaging `build/WebJob.targets` (PR #8), cutover/rollback runbook (PR #9).

## Decision (agreed)

Hosting target (`ask_user` key `hosting-target`): **App Service (Windows) web app + Windows WebJobs, keep net472, no retarget.** No framework or package retarget is a prerequisite.

## Evidence-to-task mapping

| Finding / gap | Evidence | Disposition |
|---|---|---|
| IIS.0001 (required, "ARR") | `src/NuGetGallery/Web.config` `<rewrite>` rules (lines ~424-491): in-site Rewrite/Redirect/CustomResponse only, no external proxy | App Service Windows includes URL Rewrite; no ARR proxy needed. Verify statically in T0, at runtime in T3 |
| Identity.0002 (required, Windows auth) | `Web.config:225-227,537` LocalDB `Integrated Security` dev connection strings | Already replaced by `Web.AppService.config` placeholders + App Service connection strings. Confirm in T0 |
| Local.0003 / Scale (web) | `Web.config:144` `Gallery.LuceneIndexLocation=AppData`; `LuceneCommon.cs:51-58`. App_Data is shared `D:\home` across scaled-out instances, while indexing runs on every instance (job-guard.md) | T0: set `Temp` (per-instance) in `Web.AppService.config` |
| Local.0003 (mail pickup) | `DefaultDependenciesModule.cs:1044` App_Data/Mail when `Gallery.SmtpUri` unset | T0: document `Gallery.SmtpUri` as required (Key Vault ref) |
| Scale.0003 MachineKey | `Web.config:122-126,329` | Already covered by `Gallery.MachineKey*` settings; T0 maps them to Key Vault refs |
| Security.0002/0003/0004/0103 | connection strings, SMTP credentials, certificates | T0: Key Vault reference mapping; T1: Key Vault + MI |
| Secret inventory gap | `Web.Debug.config`, `Web.Release.config`, CatalogValidation/Validation `app.config` not inspected | T0 inspects them |
| No IaC | no `*.bicep`/ARM/Terraform in repo | T1 |
| No deploy automation | `.github/workflows/nugetgallery-ci.yml` builds/tests only | T2 |
| Not validated on Azure | runbook, WebJob packaging and guard all unexercised on Azure | T3 |

## Delivery tasks

- **T0** App Service configuration and secret mapping for the web app.
- **T1** Bicep infrastructure (depends on T0).
- **T2** GitHub Actions build/deploy workflow for the web app and in-scope WebJobs (depends on T0, T1).
- **T3** Provision, deploy to staging, smoke-test and hand off (depends on T2).

In-scope WebJobs (assessment landing proposals): AccountDeleter, GitHubVulnerabilities2Db, GitHubVulnerabilities2v3, VerifyGitHubVulnerabilities (Continuous); DatabaseMigrationTools (Triggered, run as a gated pre-deploy step). GalleryTools and VerifyMicrosoftPackage are operator tools, not deployed as WebJobs.

## Out of scope (no evidence that the target requires it)

- Retargeting to modern .NET; replacing System.Data.SqlClient (Database.0003, optional); Perf.0001; Serilog (Logging.0102, works with App Insights); replacing SMTP; outbound HTTP (HTTP.0001).
- The 26 additional `NuGet.Jobs.sln` jobs packaged by PR #8: not in this assessment's scope. Deploying them needs its own assessment/plan.
