# Plan: fix security vulnerabilities in NuGetGallery (task tsk_01MA39H876D3D1PSXEE10EGFQQ)

## What "done" means

- No NuGet package that NuGetGallery resolves, direct or transitive, has a known advisory. Re-running `dotnet list <sln> package --vulnerable --include-transitive` after restore proves this. No audit is suppressed.
- The repository's own source has been reviewed for security weaknesses. Each confirmed finding is fixed with a minimal change or recorded with the reason it cannot be fixed.
- The product solutions build and their existing tests pass as before. Target frameworks are unchanged.

## Evidence gathered while planning

### Audit provenance

- api.nuget.org (including `/v3/vulnerabilities/index.json`) still fails the TLS handshake from this machine.
- The GitHub Advisory Database, which is the upstream source of NuGet Audit data, is reachable through the authenticated `gh api graphql` (`securityVulnerabilities(ecosystem: NUGET, package: …)`).
- The repository's own feed `azure-default` (`https://packagefeedproxy.microsoft.io/nuget/v3/index.json`) returns HTTP 200 and advertises `VulnerabilityInfo/6.7.0`, so NuGet Audit can run during restore in the execution phase. `nuget-build` and `dotnet-tools` also return HTTP 200.

### Inventory

- There are 161 package ids: 159 `PackageVersion` entries in `Directory.Packages.props` (with `$(NuGetClientPackageVersion)` resolved to 6.13.2) plus 2 in the root `packages.config` (MicroBuild.Core 0.3.0 and xunit.runner.console 2.9.0).
- No project overrides a version with `Version=` or `VersionOverride=`.
- `CentralPackageTransitivePinningEnabled` is `false`.

### Audit result (direct declarations)

| Package | Declared | Advisory | CVE | Severity | First fixed | Consumer |
|---|---|---|---|---|---|---|
| HtmlSanitizer | 9.0.892 | GHSA-464h-4j8h-q5mf | CVE-2026-102529 | HIGH | 9.0.967 | src/NuGetGallery (net472, legacy) |
| Microsoft.Identity.Web | 3.8.2 | GHSA-699m-v2jh-245p | CVE-2026-80092 | MODERATE | 3.16.0 | src/NuGetGallery.Services (net472;netstandard2.1) |
| System.Security.Cryptography.Pkcs | 8.0.1 | GHSA-2fmv-rv2c-59x7 | CVE-2026-70162 | MODERATE | 8.0.2 | no PackageReference; namespace used in Validation.PackageSigning.ProcessSignature |
| System.Security.Cryptography.Pkcs | 8.0.1 | GHSA-846f-f764-76mx | CVE-2026-84008 | HIGH | 8.0.2 | as above |
| Microsoft.Azure.Storage.DataMovement | 0.9.0 | GHSA-32f8-hmr3-7vxg | CVE-2024-35252 | HIGH | 2.0.5 | unreferenced (dead central entry) |

- All four fixed versions exist on `azure-default`.
- SharpZipLib 1.3.3 and the other candidates that the investigation listed have no open advisory at their declared versions.
- Transitive packages were not audited, because planning does not restore. Step 1 runs the trusted `--vulnerable --include-transitive` audit after restore.

### Compatibility notes

- HtmlSanitizer 9.0.967 (net47) depends on AngleSharp [0.17.1], AngleSharp.Css [0.17.0] and System.Collections.Immutable 10.0.10. `src/NuGetGallery/Web.config` already redirects AngleSharp to 0.17.1.0 and Collections.Immutable to 10.0.0.0.
- Microsoft.Identity.Web 3.16.0 (net472) depends on IdentityModel/Jwt 8.14.0 and STJ 8.0.5. These are below the central Jwt 8.18.0 and STJ 8.0.6, so no downgrade is expected. However, `Web.config` redirects Microsoft.IdentityModel.Tokens to 8.7.0.0, which must match the version that resolves.

## Decisions

- **Code review scope** (`code-security-review-scope`, asked 2026-12-18, answered by the user): "Packages, plus a code scan that fixes findings".
- Version ownership is central: each package version is edited once, in `Directory.Packages.props`. Because transitive pinning is off, a vulnerable transitive package is fixed with a targeted direct reference or a parent upgrade, not by turning on global pinning.
- DataMovement is unreferenced. Bumping it to 2.0.5 or removing the dead entry both remove the declared vulnerable version, and the executor records which one it chose.

## Steps

1. **Fix the vulnerable NuGet packages (direct and transitive)** (task, modify). Owns `Directory.Packages.props`, any targeted `PackageReference` additions and binding redirects. It records a baseline build, tests and audit, applies the four fixes, re-audits all six solutions and fixes the transitive advisories. Brief: `files/tasks/nuget-package-remediation.md` in the planner session.
2. **Review the source code and fix confirmed findings** (stage, modify, depends on 1). Covers the source, config and scripts of the whole repository, which is too large to read in this session, so it plans its own review and fix children. It depends on step 1 so its fixes build on the remediated packages, and so both steps do not edit `Web.config` and the binding redirects at the same time. Brief: `files/tasks/code-security-review.md`.

### Why the work is split

- The package work is one atomic, independently verifiable change: one central file plus redirects, proved by the audit command.
- The code review is a different kind of work with unread scope (143 projects), so it is a separate stage.

## Other repositories

`eShopUpgrade` is handled by its own task. The project graph shows no cross-repository package dependencies, so nothing here affects it.
