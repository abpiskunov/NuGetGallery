# Projects and dependencies analysis

This document provides a comprehensive overview of the projects and their dependencies in the context of upgrading to .NETCoreApp,Version=v10.0.

> **Coverage disclosure (aggregate, all 143 projects):** every project was published at commit 841573842 (`assessment_01M9HDJX6NP30KMM713FBGJ6M7`, composed under assessment Stage `tsk_01M9H7ZZHR7B5BN4MNFAJ9F3PJ`: 143 assessed, 1 complete, 142 partial). That scan ran without a full restore/compile, so code-based (API) counts are a lower bound. Every aggregate count on this page and in `assessment/api-issues/` and `assessment/nuget/` comes from that scan.
>
> **Fresh host results (`src/NuGetGallery/NuGetGallery.csproj` only):** the host was rescanned with a full restore (`assessment_01M9HFPE2ZAJ2NQ1SR4KD2RQS2`, source revision 16fe021cd, which differs from 841573842 only in this folder). It published 8,678 findings in 18 batches with no size refusal. The largest published snippet is 214 bytes. Only [projects/NuGetGallery.md](assessment/projects/NuGetGallery.md) shows these results; the aggregate counts above were not recomputed.
>
> **Limitation (graph association):** that import was published with an empty subject coverage. The attempt warns that the project was "retained as an unassociated observation", and its own tiles count zero assessed units. It was also scanned at 16fe021cd, so coverage composed at 841573842 still counts the host from the earlier partial scan. The fresh findings are in the live graph, but they do not change the composed coverage figures.
>
> **Oversized snippet (formerly 19,980 bytes):** the unrestored diagnostic that caused the earlier size refusal covers `CreatePackageInternal` in `src/NuGetGallery/Controllers/ApiController.cs`. It is now published at two anchors, each with its key first line as the snippet:
>
> | Rule | Published anchor | Published snippet (key line) | Diagnostic | Omitted source range (read in file) |
> | :--- | :--- | :--- | :--- | :--- |
> | Api.0001 (binary incompatible) | `ApiController.cs:534:9` | `private async Task<ActionResult> CreatePackageInternal()` | `System.Web.Mvc.ActionResult` is not supported; use `Microsoft.AspNetCore.Mvc.ActionResult` | method, lines 534–871 |
> | Api.0002 (source incompatible) | `ApiController.cs:539:13` | `try` | API is available in `Microsoft.AspNetCore.SystemWebAdapters` 1.4.0 | `try` block, lines 539–849 |
>
> The statement-level findings inside that range are published separately at their own lines. One example is Api.0001/Api.0002 at `ApiController.cs:546:17` (`var policyResult = await SecurityPolicyService.EvaluateUserPoliciesAsync(securityPolicyAction, …)`). The ranges come from brace matching in the source, which is identical at 841573842 and 16fe021cd. The earlier local report that measured 19,980 bytes was not retained, so its exact byte span is not reproduced here.

Detailed findings live alongside this file in `assessment/`. This page is the index: read it first, then open only the documents you need.

## Table of Contents

- [Executive Summary](#executive-summary)
  - [Highlevel Metrics](#highlevel-metrics)
  - [Projects Compatibility](#projects-compatibility)
  - [Package Compatibility](#package-compatibility)
  - [API Compatibility](#api-compatibility)
  - [Binding Redirect Configuration](#binding-redirect-configuration)
- [Top API Migration Challenges](#top-api-migration-challenges)
  - [Technologies and Features](#technologies-and-features)
  - [Most Frequent API Issues](#most-frequent-api-issues)
- [Detailed Reports](#detailed-reports)
  - [Aggregate NuGet packages details](assessment/nuget/aggregate-packages.md)
  - [Most Frequent API Issues (complete list)](assessment/api-issues/most-frequent-api-issues.md)
  - [Project Details](#project-details)

## Executive Summary

### Highlevel Metrics

| Metric | Count | Status |
| :--- | :---: | :--- |
| Total Projects | 143 | 138 require upgrade |
| Total NuGet Packages | 141 | 56 need upgrade |
| Total Code Files | 2797 |  |
| Total Code Files with Incidents | 704 |  |
| Total Lines of Code | 385001 |  |
| Total Number of Issues | 5777 |  |
| Proposed Target Framework | net10.0, net472;netstandard2.0;net10.0, net472;netstandard2.1;net10.0 |  |
| Estimated LOC to modify | 5479+ | at least 1.4% of codebase |

### Projects Compatibility

| Difficulty | Projects | Percentage |
| :--- | :---: | :---: |
| 🔴 High | 2 | 1.4% |
| 🟢 Low | 136 | 95.1% |
| ✅ None | 5 | 3.5% |
| ***Total Projects*** | ***143*** | ***100%*** |

🧪 **Test Coverage** — 87 of these projects are risky enough to add behavior-locking tests before upgrading, to catch regressions the upgrade may introduce. Requires the **dotnet-test** plugin. The per-project breakdown is in [the project inventory](assessment/projects/index.md).

This repository has 143 projects. The per-project compatibility table is in [the project inventory](assessment/projects/index.md).

### Package Compatibility

| Status | Count | Percentage |
| :--- | :---: | :---: |
| ✅ Compatible | 85 | 60.3% |
| ⚠️ Incompatible | 31 | 22.0% |
| 🔄 Upgrade Recommended | 25 | 17.7% |
| ***Total NuGet Packages*** | ***141*** | ***100%*** |

### API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 1749 | High - Require code changes |
| 🟡 Source Incompatible | 987 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 2743 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 169540 |  |
| ***Total APIs Analyzed*** | ***175019*** |  |

### Binding Redirect Configuration

| Severity | Count | Description |
| :--- | :---: | :--- |
| 🔴Mandatory | 7 | Must be fixed to avoid runtime failures |
| 🟡Potential | 6 | May cause issues in certain scenarios |
| ***Total Binding Issues*** | ***13*** | ***Across 2 project(s)*** |

## Top API Migration Challenges

### Technologies and Features

| Technology | Issues | Percentage | Migration Path |
| :--- | :---: | :---: | :--- |
| ASP.NET Framework (System.Web) | 2226 | 40.6% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |
| WCF Client APIs | 44 | 0.8% | WCF client-side APIs for building service clients that communicate with WCF services. These APIs are available as exact equivalents via NuGet packages - add System.ServiceModel.* NuGet packages (System.ServiceModel.Http, System.ServiceModel.Primitives, System.ServiceModel.NetTcp, etc.) |
| Legacy Configuration System | 43 | 0.8% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |
| Legacy Cryptography | 13 | 0.2% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |
| Deprecated Remoting & Serialization | 6 | 0.1% | Legacy .NET Remoting, BinaryFormatter, and related serialization APIs that are deprecated and removed for security reasons. Remoting provided distributed object communication but had significant security vulnerabilities. Migrate to gRPC, HTTP APIs, or modern serialization (System.Text.Json, protobuf). |
| AppDomain APIs | 1 | 0.0% | AppDomain-related APIs that are unsupported in .NET Core due to architectural changes. AppDomains were used for isolation but have been replaced by AssemblyLoadContext API for loading assemblies. Most AppDomain scenarios are not supported; redesign application isolation approach. |

### Most Frequent API Issues

| API | Count | Percentage | Category |
| :--- | :---: | :---: | :--- |
| T:System.Uri | 2163 | 39.5% | Behavioral Change |
| M:System.Uri.#ctor(System.String) | 344 | 6.3% | Behavioral Change |
| P:System.Uri.AbsoluteUri | 122 | 2.2% | Behavioral Change |
| T:System.Data.SqlClient.SqlConnection | 113 | 2.1% | Source Incompatible |
| T:System.Web.Routing.HttpMethodConstraint | 96 | 1.8% | Binary Incompatible |
| T:System.Web.DynamicData.MetaTable | 72 | 1.3% | Binary Incompatible |
| T:System.Web.DynamicData.MetaColumn | 69 | 1.3% | Binary Incompatible |
| T:System.Web.UI.Control | 63 | 1.1% | Binary Incompatible |
| T:System.Web.Routing.RouteValueDictionary | 60 | 1.1% | Binary Incompatible |
| M:System.Web.Routing.RouteValueDictionary.Add(System.String,System.Object) | 57 | 1.0% | Binary Incompatible |

The table above is the top 10. See [the complete list](assessment/api-issues/most-frequent-api-issues.md) for every affected API.

## Detailed Reports

- [Aggregate NuGet packages details](assessment/nuget/aggregate-packages.md)
- [Most Frequent API Issues (complete list)](assessment/api-issues/most-frequent-api-issues.md)

### Project Details

- [All 143 projects](assessment/projects/index.md)

