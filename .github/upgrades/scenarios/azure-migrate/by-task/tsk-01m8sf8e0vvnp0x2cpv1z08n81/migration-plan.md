# NuGetGallery Azure migration plan (Windows VM lift-and-shift)

Decision (`hosting-target`, user): Azure VM (Windows, IIS) lift-and-shift, no application code changes. Overrides the earlier App Service assumption in `by-task/tsk-01m7a1x5pfdz4t4vns6s2ynsaq/cutover-rollback-runbook.md`.

Evidence: assessment synthesis (75/75 units, target `Any`, source 8415738; 0 secrets observed in bounded config reads). Analyzer coverage is partial. The repository has no IaC (no `.bicep`), only CI. All deployable apps are net472 (the gallery web app is System.Web MVC), so they run unmodified on Windows/IIS. The App Service and ACA landing proposals are not adopted. Data stores (SQL, storage, Search) remain existing Azure resources referenced by parameter; they are not re-provisioned.

## Slices and edges

1. IaC: Bicep for network, Windows VM(s) with IIS, identity, Key Vault, monitoring. No dependencies.
2. Web app deployment: package and deploy `src/NuGetGallery` to IIS with VM config separate from code. Depends on 1.
3. Jobs on the VM: install net472 jobs (31 JobRunner executables) as services or scheduled tasks. Depends on 1.
4. Runbook: VM cutover and rollback. Depends on 2 and 3.

Not planned (not evidence-justified): .NET ports, ACA, App Service, Linux. Ng and SplitLargeFiles deployment path stays an open question for slice 3.
