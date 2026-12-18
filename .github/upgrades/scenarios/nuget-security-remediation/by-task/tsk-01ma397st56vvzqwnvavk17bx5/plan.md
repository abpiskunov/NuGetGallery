# Plan: NuGetGallery NuGet security remediation (tsk_01MA397ST56VVZQWNVAVK17BX5)

## Decision

One step, done by this node. Packages are centrally managed in the root `Directory.Packages.props`
(`ManagePackageVersionsCentrally=true`, `CentralPackageTransitivePinningEnabled=false`,
`EnablePackageVersionOverride=true`), and `Directory.Build.targets` adds `Microsoft.SourceLink.GitHub`
to every project. Every audited vulnerability is resolved by editing those central files (plus a few
project-level references or pins), and all consumers live in this repository. That is one reviewable
pull request whose checks (per-project audit + builds) prove it, so the scope is atomic and is not split.
Splitting per package would create conflicting edits to the same file.

## Evidence

Investigation report `art_01MA3AA96QM9WP3JZES4ZCPFJV`, audit by
`dotnet list <proj> package --vulnerable --include-transitive` per .csproj (136 of 143 audited):

- Aspire.Dashboard.Sdk.win-x64 13.5.3 Critical GHSA-4g86-54fm-h9h8 (transitive via Aspire.Hosting.Testing 13.5.3)
- Aspire.Hosting / Aspire.Hosting.AppHost 13.5.3 High GHSA-f7vh-h5g3-7jrh (transitive)
- HtmlSanitizer 9.0.892 High GHSA-464h-4j8h-q5mf (direct; NU1903 blocks restore of 7 projects)
- Microsoft.Identity.Web 3.8.2 Moderate GHSA-699m-v2jh-245p (direct)
- System.Net.Http 4.3.0 High GHSA-7jgj-8wvc-jh57 (transitive, NuGet.Services.V3)
- System.Text.RegularExpressions 4.3.0 High GHSA-cmhx-cq75-c4mj (transitive, 5 projects)
- MessagePack 2.5.302 Moderate GHSA-qhrr-8q5h-9q3h (transitive, Aspire)
- Microsoft.Build.Tasks.Git 8.0.0 Moderate GHSA-23fw-v26w-5fgq (transitive via Microsoft.SourceLink.GitHub 8.0.0)

Open: 7 projects un-audited until HtmlSanitizer is fixed; root packages.config not audited; fixed
versions not yet looked up (executor picks the smallest patched compatible version per advisory).

## Acceptance

See the plan artifact; summarised: none of the eight advisories remain in the per-project audit,
the 7 blocked projects restore and are audited, NuGet.Jobs.sln and NuGetGallery restore/build,
tests of changed consumers pass, no target framework change and no audit suppression.
Any vulnerability with no compatible fix is reported, not forced, and becomes separate replacement work.

## Step

1. Remediate audited NuGet vulnerabilities in NuGetGallery (modify) — brief in the step's intent file.

## Notes

- No cross-repository consumers; eShopUpgrade is handled by its own task.
- No exclusions recorded for this work item.
- No person decisions were needed.
