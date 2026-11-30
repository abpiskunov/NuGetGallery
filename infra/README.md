# NuGetGallery Azure infrastructure (Bicep)

`main.bicep` (resource-group scope) provisions: Log Analytics + Application Insights, Windows App Service plan,
web app (Always On, HTTPS only, system identity, health check `/api/health-probe`) with a `staging` slot
(warmup via `WEBSITE_SWAP_WARMUP_PING_PATH`), a packages/content storage account with containers, a separate
storage account for the WebJob duplicate-execution guard (`job-guard` container), and a Key Vault (RBAC).

## Assumptions

- **App Service (Windows) is owner-unconfirmed.** The web app and ~11 job executables had no landing proposal in the assessment; the app is net472/System.Web, so Windows App Service is assumed. The plan SKU is a parameter.
- **SQL is shared with the legacy host and is not created or migrated here.** Existing server/database names are parameters; connection strings are Key Vault secrets. Schema changes must stay additive while both hosts are live.
- **No secrets in source.** App settings use `@Microsoft.KeyVault(...)` references. Populate the secrets (names in `kvSecretNames`, plus `jobGuardSecretName`) out-of-band after deployment; the web app and staging slot identities get Key Vault Secrets User. Machine key secrets must match the legacy host.
- All storage connection settings share one secret (`Gallery-AzureStorage-ConnectionString`); split per purpose later if needed. Optional settings (auth, Service Bus, search, SMTP) in `docs/AppServiceSettings.md` are not set here.
- Live Azure provisioning was not validated; only template compilation.

## Parameters

| Parameter | Description |
|---|---|
| `environmentName` | Name used in resources (`dev`, `prod`) |
| `siteRoot` | Public URL (`Gallery.SiteRoot`) |
| `appServicePlanSku` | Plan SKU (default `P1v3`) |
| `sqlServerFqdn`, `galleryDbName`, `supportRequestDbName`, `validationDbName` | Existing shared SQL (reference only) |
| `storageSku`, `packageContainers` | Storage account SKU and containers |
| `kvSecretNames` | Key Vault secret names referenced by settings |
| `machineKeyDecryption`, `machineKeyValidationAlgorithm` | Non-secret machine key algorithms |
| `jobGuardSecretName`, `jobArgs` | WebJob `JOB_GUARD_STORAGE` (KV reference) and `JOB_ARGS` |
| `keyVaultAdminObjectIds` | Principals allowed to set secrets |
| `logRetentionDays` | Log Analytics retention |

Per-environment values live in `dev.bicepparam` / `prod.bicepparam` (placeholders to replace).

## Usage

```
az bicep build --file infra/main.bicep
az deployment group create -g <rg> -p infra/dev.bicepparam
```
