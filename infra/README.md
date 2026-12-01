# NuGetGallery Windows VM (IIS) infrastructure

Bicep for lift-and-shift hosting of the net472 gallery and jobs on Windows Server VM(s) with IIS and ASP.NET 4.8 features.

Provisions: VNet/NSG, VM(s) with system-assigned identity, public IP, Log Analytics, Application Insights, Azure Monitor agent, a custom script extension that configures IIS at boot (`scripts/configure-iis.ps1`), and a Key Vault Secrets User role assignment on an **existing** Key Vault.

Existing SQL, storage and search are referenced by parameter only. Placeholder values in `dev.bicepparam` / `prod.bicepparam` must be replaced with real names. No secrets are stored; `adminPassword` is read from the `VM_ADMIN_PASSWORD` environment variable.

Validate (no deployment or what-if has been run). Compile with `VM_ADMIN_PASSWORD` unset and discard the output: `build-params` otherwise writes the password in plaintext to a local `.json` file (`secureString` does not protect generated parameter files). Generated `infra/*.json` files are git-ignored as a safeguard.

    Remove-Item Env:VM_ADMIN_PASSWORD -ErrorAction SilentlyContinue
    az bicep build --file infra/main.bicep --stdout > $null
    az bicep build-params --file infra/dev.bicepparam --stdout > $null
    az bicep build-params --file infra/prod.bicepparam --stdout > $null

For deployment, set `VM_ADMIN_PASSWORD` only in the deploying session and pass the `.bicepparam` file directly (e.g. `az deployment group create --resource-group <name> --parameters infra/prod.bicepparam`); never write or print the compiled parameters.

Exposure: `webSourceCidr` (CIDR or service tag; empty disables the HTTP/HTTPS NSG rule) and `assignPublicIp` are set per environment in the `.bicepparam` files; restrict them as needed.

Prerequisites and handoff:
- The existing Key Vault must use Azure RBAC authorization, and the deployer needs permission to create role assignments on it (e.g. User Access Administrator/Owner).
- The boot script installs IIS, ASP.NET 4.x features and the IIS URL Rewrite module (required by the gallery's `Web.config`) and creates an HTTP (port 80) binding only. Serving the gallery, which requires SSL by default, needs a TLS certificate and HTTPS binding added separately.
- Web content is deployed to `C:\inetpub\NuGetGallery`. Jobs are deployed separately (e.g. as scheduled tasks or services in their own directory), not into the web root.
- Application Insights/data collection rules and instrumentation are not configured here.
