# NuGetGallery infrastructure (Bicep)

Deploys NuGetGallery to Azure App Service (Windows, net472 retained). No application changes; behavior is unchanged.

## What it creates

- App Service plan, web app (system-assigned identity, Always On, health check `/api/health-probe`) and a `staging` slot (own identity, same settings, `WEBSITE_SWAP_WARMUP_PING_PATH=/api/health-probe`).
- Key Vault (RBAC); web app and slot identities get *Key Vault Secrets User*.
- Gallery storage account with the containers named in `CoreConstants.Folders` (`packages`, `symbol-packages` and `v3-flatcontainer` are public-blob, as the app returns unsigned URIs for them; the account allows blob public access) plus a private, empty `nuget-cdnstats` container. Use it only for a fresh environment (e.g. dev) with no existing data.
- A separate job-guard storage account and `job-guard` container (see `job-guard.md`).

**Existing environments (overlap with the legacy host):** both hosts must use the same data. Point every `Gallery-AzureStorage-*` secret at the existing storage accounts the legacy host uses, not at the new gallery account. In particular, `Gallery-AzureStorage-Statistics-ConnectionString` and `-Alternate` must point at the account whose `nuget-cdnstats` container is already populated by the statistics jobs; the new account's `nuget-cdnstats` is empty, so pointing statistics at it would show no reports or download counts. Moving statistics to a new account requires first moving the data and repointing the statistics producer jobs, which is out of scope here.
- Log Analytics and Application Insights.
- App settings and `SQLAzure` connection strings named as in `docs/AppServiceSettings.md`.

## Secrets

No secret values are committed. Secrets are Key Vault references; create these secrets in the vault after deployment (names are overridable via parameters):

- SQL: `Gallery-SqlServer`, `Gallery-SupportRequestSqlServer`, `Gallery-ValidationSqlServer` (point at the same databases as the legacy host).
- Machine key (same as legacy host): `Gallery-MachineKeyDecryptionKey`, `Gallery-MachineKeyValidationKey`.
- Storage connection strings: `Gallery-AzureStorage-<Auditing|UserCertificates|Content|Errors|Packages|FlatContainer|Statistics|Uploads|Revalidation>-ConnectionString` and `Gallery-AzureStorage-Statistics-ConnectionString-Alternate`.

Conditional settings (Service Bus, Auth, SMTP, ReCaptcha, etc.) are not set; pass non-secret ones through `additionalAppSettings`, and use Key Vault references for secret ones. The job-guard connection string for WebJobs is also supplied by the deployer from the job-guard account.

## Usage

Parameters per environment are in `parameters/` (`dev`, `staging`, `prod`). Replace the `example.org` site roots first.

```
az bicep build --file infra/main.bicep
az deployment group create -g <rg> -p infra/parameters/dev.bicepparam
```

Azure SQL servers/databases, DNS/CDN and WebJob deployment are out of scope. Templates were validated with `bicep build` only, not deployed.
