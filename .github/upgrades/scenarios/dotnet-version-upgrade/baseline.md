# W1 baseline and SDK pin (commit 8415738)

Target: .NET 10 (LTS). No TFM or project format was changed. Logs are kept in the run `artifacts/` directory (`base-*.log` before, `post-*.log` after).

## Environment
- Local SDKs: 8.0.428, 10.0.203/300/302/404, 11.0.100-rc.1. 8.0.318 (the old pin) is not installed.
- Before: `global.json` was `8.0.318` + `latestMajor`, so `dotnet --version` resolved to **10.0.404**. The baseline already ran on the 10 SDK.
- After: `global.json` is `10.0.404` + `latestFeature`, `allowPrerelease` false. `dotnet --version` is 10.0.404.

## Baseline (unchanged tree)

| Entry point | Command | Result |
|---|---|---|
| NuGet.Server.Common.sln, NuGetGallery.sln, NuGet.Jobs.sln, NuGet.Jobs.FunctionalTests.sln | `build.ps1` | All four build and package. The `Restoring solution packages` step completes. One error, inside the `Building gallery solution` step: `nuget.exe restore NuGetGallery.sln` returns 1 because of NU1903 (HtmlSanitizer 9.0.892, warning as error). The step continues and finishes. It fails on the unchanged tree (`base-build.log` lines 8805-8958). |
| Common, Gallery and Jobs tests | `test.ps1` | 54 projects pass. 2 fail (below). |
| NuGetGallery.FunctionalTests.sln | `tests/Scripts/BuildGalleryFunctionalTests.ps1` | **Fails**. The outer `dotnet restore` completes. During `dotnet build`, the AppHost nested MSBuild restore raises NU1903 (HtmlSanitizer 9.0.892, warning as error) on `src/NuGetGallery`, which surfaces as MSB3073. Build-only, suites not run. |
| NuGet.Jobs.FunctionalTests.sln | `dotnet restore` and `dotnet build -c Release` | 0 errors, 8 warnings. Suites not run (no environment). |
| NuGetGallery.Aspire.slnx | `dotnet build` | **Fails** with the same NU1903 and MSB3073 as above. |

Functional suites (RunAspireFunctionalTests.ps1, RunAzureSearchFunctionalTests.ps1, and so on) were not run: they need Azure, SQL or Aspire environments. They are **not run (build-only)**, not passed.

### Test results, `test.ps1`
Every test project passes except two. Notable counts:
- NuGetGallery.Facts 11081 passed, 2 skipped.
- NuGetGallery.Core.Facts 1157 passed, 19 skipped.
- NuGet.Services.Configuration.Tests 154 passed, 1 skipped.
- Validation.Common.Job.Tests 100 passed, 7 skipped.
- Validation.Orchestrator.Tests 613 passed, 1 skipped.
- NuGet.Services.SearchService.Core.Tests (net8.0) 110 passed.

**Pre-existing failures** (68 results). Both projects are certificate and signature integration tests. They need online revocation checks or trusted test certificates, which this machine does not provide.

`Validation.PackageSigning.ProcessSignature.Tests` (49 failed, 75 passed, 2 skipped), class `SignatureValidatorIntegrationTests`:
AcceptsAcceptableRepositoryCounterSignatures, AcceptsAcceptableRepositorySignatures, AcceptsAuthorSignatureWithIncorrectTimestampAuthorityCertificateHash, AcceptsExpiredAuthorSigningCertificate, AcceptsExpiredRepositorySigningCertificate, AcceptsRepositoryCounterSignatureWithExpiredSigningCertificate, AcceptsRepositoryCounterSignatureWithIncorrectTimestampAuthorityCertificateHash, AcceptsRepositorySignatureWithIncorrectTimestampAuthorityCertificateHash, AcceptsTrustedSigningCertificateWithUnavailableRevocation, AcceptsTrustedTimestampingCertificateWithUnavailableRevocation, AcceptsValidSignedPackage, RejectInvalidSignatureContentVersion, RejectsAuthorCounterSignatures, RejectsInvalidSignatureContent, RejectsInvalidSignedCms, RejectsMultipleSignatures, RejectsMutuallyExclusiveCounterSignaturesCommitmentTypes (both theory rows), RejectsNonAuthorSignature, RejectsPackageWithAddedFile, RejectsPackageWithModifiedFile, RejectsUntrustedTimestampingCertificate, RejectsZip64Packages, StripsRepositoryCounterSignatureWithNoTimestamp, StripsRepositoryCounterSignatureWithUnallowedRepositoryUrl, StripsRepositoryCounterSignatureWithUnallowedSigningCertificate, StripsRepositoryCounterSignatureWithUntrustedSigningCertificate, StripsRepositoryCounterSignatureWithUntrustedTimestamp, StripsRepositorySignatureWithNoTimestamp, StripsRepositorySignatureWithUnallowedRepositoryUrl, StripsRepositorySignatureWithUnallowedSigningCertificate, StripsRepositorySignatureWithUntrustedSigningCertificate, StripsRepositorySignatureWithUntrustedTimestamp, WhenRepositoryCounterSignatureIsTampered_{RejectsAtIngestion, ThrowsOnRevalidate}, WhenRepositoryCounterSignatureWithRevokedSigningCertificate_{StripsAtIngestion, ThrowsOnRevalidate}, WhenRepositoryCounterSignatureWithRevokedTimestampingCertificate_{StripsAtIngestion, ThrowsOnRevalidate}, WhenRepositoryCounterSigned_{AcceptsTrustedSigningCertificateWithUnavailableRevocation, AcceptsTrustedTimestampingCertificateWithUnavailableRevocation, RejectsUntrustedSigningCertificate, RejectsUntrustedTimestampingCertificate}, WhenRepositorySignatureIsTampered_{StripsAtIngestion, ThrowsOnRevalidate}, WhenRepositorySignatureWithRevokedSigningCertificate_{StripsAtIngestion, ThrowsOnRevalidate}, WhenRepositorySignatureWithRevokedTimestampingCertificate_{StripsAtIngestion, ThrowsOnRevalidate}.

`Validation.PackageSigning.ValidateCertificate.Tests` (19 failed, 98 passed):
- `CertificateValidationMessageHandlerIntegrationTests`: ValidateSigningCertificate (5 theory rows) and ValidateTimestampingCertificate.
- `OnlineCertificateVerifierIntegrationTests`: ExpiredAndRevokedEndCertificate, ExpiredEndCertificate, PartialChainAndRevokedEndCertificate, PartialChainButIntermediateCertificateIsProvided, PartialChainEndCertificate, RevokedEndCertificate, RevokedParentCertificate, UnknownCertificate, ValidCodeSigningCertificate, ValidCodeSigningCertificateFailsAsTimestampingCertificate, ValidTimestampingCertificate, ValidTimestampingCertificateFailsAsSigningCertificate, WeakSignatureParentCertificate.

## Changes
- `global.json`: 10.0.404, `rollForward` latestFeature, `allowPrerelease` false.
- `NuGetGallery-CI.yml` and `NuGetGallery-CI-dnceng.yml`: a `UseDotNet@2` step with `useGlobalJson: true` (working directory `$(NuGetGalleryPath)`) after checkout, in every job that runs dotnet or msbuild. The StatsLogParser (Python) jobs are left alone. The agent images cannot be verified from the repo, so the SDK is installed explicitly.
  - In the Common, Gallery and Jobs build-and-test jobs, the step also sets `installationPath: 'C:\Program Files\dotnet'`. The SDK 10 is then added beside the image's machine-wide shared frameworks, so the net8.0 test projects still resolve `Microsoft.NETCore.App` 8.0 and `Microsoft.AspNetCore.App` 8.0, the same way they did before the change. No runtime below 10 is pinned.
  - The Aspire and artifacts jobs use the default tool cache. They run no net8.0 tests: the Aspire functional tests target net10.0.
- `Release-trigger.yml`: a `UseDotNet@2` step (`packageType: sdk`, `version: 10.0.x`) is added before the trigger steps. The script only calls the Azure DevOps REST API, so the step only guarantees the agent has the target SDK.
- Scripts (`build.ps1`, `build.shared.ps1`, `test.ps1`, `build/common.ps1`, `tests/Scripts/*`): no SDK or runtime version below 10 is pinned. No change was needed.
- `Directory.Build.targets`: unchanged. `LangVersion` and `GenerateAssembly*Attribute=false` are kept.
- `Directory.Packages.props`: **NetAnalyzers kept at 8.0.0, MicroBuild.Core kept at 0.3.0**.
  - Trial with NetAnalyzers 10.0.100: the gallery build fails with new rule CA2022 (inexact `FileStream.Read`) at `src/NuGetGallery/Services/SymbolPackageService.cs(206,17)`. The repo treats analyzer diagnostics as errors.
  - Fixing it needs a source change, which is out of scope for W1. The 10 SDK ships its own built-in analyzers, so 8.0.0 builds fine.
  - Log: `trial-netanalyzers10-build.log`. Revisit the bump in a later wave together with the CA2022 fix.

## After the pin (SDK 10.0.404, latestFeature)
Results match the baseline exactly:
- `build.ps1`: the same four solutions build. The same single error appears: `nuget.exe restore NuGetGallery.sln` fails with NU1903 inside `Building gallery solution` (`post-build.log` lines 4570-4723).
- `test.ps1`: the same 56 projects with identical pass/fail/skip counts. The same 68 failures (`diff` of the failing test names is empty).
- NuGetGallery.FunctionalTests.sln and NuGetGallery.Aspire.slnx: the same NU1903 and MSB3073 failures.
- NuGet.Jobs.FunctionalTests.sln: 0 errors, 8 warnings.

No regressions. No new failures.

## Notes for later waves
- NU1903 (HtmlSanitizer 9.0.892) breaks `dotnet restore` of `src/NuGetGallery` because warnings are errors. It blocks the FunctionalTests and Aspire entry points. It needs a package bump or an audit suppression decision.
- CI note: by default, `UseDotNet` installs into `Agent.ToolsDirectory/dotnet` and makes it the only dotnet root. .NET 7+ hosts do not fall back to the machine-wide install, so the net8.0 test projects would lose their .NET 8 shared frameworks. `NuGet.Services.SearchService.Core.Tests` needs `Microsoft.AspNetCore.App` 8.0. The three test jobs therefore install the SDK into `C:\Program Files\dotnet`, where the image's 8.0 runtimes already are. This assumes the hosted Windows agents can write to that folder (they run as administrator). It is not verified on a clean agent from this repo. Locally, SDK 10.0.404 and the 8.0 and 10.0 shared frameworks share that root, and all 110 SearchService.Core tests pass. Once the last net8.0 test project is retargeted, `installationPath` can be dropped.
