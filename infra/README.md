# NuGetGallery Windows VM (IIS) infrastructure

Bicep for lift-and-shift hosting of the net472 gallery and jobs on Windows Server VM(s) with IIS and ASP.NET 4.8 features.

Provisions: VNet/NSG, VM(s) with system-assigned identity, public IP, Log Analytics, Application Insights, Azure Monitor agent, a custom script extension that configures IIS at boot (`scripts/configure-iis.ps1`), and a Key Vault Secrets User role assignment on an **existing** Key Vault.

Existing SQL, storage and search are referenced by parameter only. Placeholder values in `dev.bicepparam` / `prod.bicepparam` must be replaced with real names. No secrets are stored; `adminPassword` is read from the `VM_ADMIN_PASSWORD` environment variable.

Validate (no deployment or what-if has been run):

    az bicep build --file infra/main.bicep
    az bicep build-params --file infra/dev.bicepparam
    az bicep build-params --file infra/prod.bicepparam

Deploy the application bits (web site content, jobs) separately into `C:\inetpub\NuGetGallery`.
