# Projects and dependencies analysis

This document provides a comprehensive overview of the projects and their dependencies in the context of upgrading to .NETCoreApp,Version=v10.0.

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
| Total NuGet Packages | 504 | 65 need upgrade |
| Total Code Files | 2797 |  |
| Total Code Files with Incidents | 976 |  |
| Total Lines of Code | 385001 |  |
| Total Number of Issues | 14687 |  |
| Proposed Target Framework | net10.0, net472;netstandard2.0;net10.0, net472;netstandard2.1;net10.0 |  |
| Estimated LOC to modify | 14368+ | at least 3.7% of codebase |

### Projects Compatibility

| Difficulty | Projects | Percentage |
| :--- | :---: | :---: |
| 🔴 High | 2 | 1.4% |
| 🟡 Medium | 2 | 1.4% |
| 🟢 Low | 134 | 93.7% |
| ✅ None | 5 | 3.5% |
| ***Total Projects*** | ***143*** | ***100%*** |

🧪 **Test Coverage** — 65 of these projects are risky enough to add behavior-locking tests before upgrading, to catch regressions the upgrade may introduce. Requires the **dotnet-test** plugin. The per-project breakdown is in [the project inventory](assessment/projects/index.md).

This repository has 143 projects. The per-project compatibility table is in [the project inventory](assessment/projects/index.md).

### Package Compatibility

| Status | Count | Percentage |
| :--- | :---: | :---: |
| ✅ Compatible | 439 | 87.1% |
| ⚠️ Incompatible | 41 | 8.1% |
| 🔄 Upgrade Recommended | 24 | 4.8% |
| ***Total NuGet Packages*** | ***504*** | ***100%*** |

### API Compatibility

| Category | Count | Impact |
| :--- | :---: | :--- |
| 🔴 Binary Incompatible | 8312 | High - Require code changes |
| 🟡 Source Incompatible | 2133 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 3923 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 380462 |  |
| ***Total APIs Analyzed*** | ***394830*** |  |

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
| ASP.NET Framework (System.Web) | 9595 | 66.8% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |
| Legacy Configuration System | 57 | 0.4% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |
| WCF Client APIs | 45 | 0.3% | WCF client-side APIs for building service clients that communicate with WCF services. These APIs are available as exact equivalents via NuGet packages - add System.ServiceModel.* NuGet packages (System.ServiceModel.Http, System.ServiceModel.Primitives, System.ServiceModel.NetTcp, etc.) |
| WCF Data Services | 24 | 0.2% | WCF Data Services (OData) APIs for exposing data through OData endpoints that are not supported in .NET Core/.NET. WCF Data Services provided OData v1-v3 support but is obsolete. Migrate to OData v4+ libraries or ASP.NET Core OData. |
| Legacy Cryptography | 14 | 0.1% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |
| IdentityModel & Claims-based Security | 12 | 0.1% | Windows Identity Foundation (WIF), SAML, and claims-based authentication APIs that have been replaced by modern identity libraries. WIF was the original identity framework for .NET Framework. Migrate to Microsoft.IdentityModel.* packages (modern identity stack). |
| Deprecated Remoting & Serialization | 8 | 0.1% | Legacy .NET Remoting, BinaryFormatter, and related serialization APIs that are deprecated and removed for security reasons. Remoting provided distributed object communication but had significant security vulnerabilities. Migrate to gRPC, HTTP APIs, or modern serialization (System.Text.Json, protobuf). |
| AppDomain APIs | 1 | 0.0% | AppDomain-related APIs that are unsupported in .NET Core due to architectural changes. AppDomains were used for isolation but have been replaced by AssemblyLoadContext API for loading assemblies. Most AppDomain scenarios are not supported; redesign application isolation approach. |

### Most Frequent API Issues

| API | Count | Percentage | Category |
| :--- | :---: | :---: | :--- |
| T:System.Uri | 3012 | 21.0% | Behavioral Change |
| T:System.Web.Mvc.ActionResult | 420 | 2.9% | Binary Incompatible |
| M:System.Uri.#ctor(System.String) | 378 | 2.6% | Behavioral Change |
| T:System.Web.Mvc.JsonResult | 333 | 2.3% | Binary Incompatible |
| T:System.Web.Mvc.UrlHelper | 300 | 2.1% | Binary Incompatible |
| T:System.Web.HttpContextBase | 246 | 1.7% | Source Incompatible |
| P:System.Uri.AbsoluteUri | 207 | 1.4% | Behavioral Change |
| T:System.Web.HttpRequestBase | 173 | 1.2% | Source Incompatible |
| T:System.Web.Mvc.ViewResult | 143 | 1.0% | Binary Incompatible |
| T:System.Web.Routing.Route | 135 | 0.9% | Binary Incompatible |

The table above is the top 10. See [the complete list](assessment/api-issues/most-frequent-api-issues.md) for every affected API.

## Detailed Reports

- [Aggregate NuGet packages details](assessment/nuget/aggregate-packages.md)
- [Most Frequent API Issues (complete list)](assessment/api-issues/most-frequent-api-issues.md)

### Project Details

- [All 143 projects](assessment/projects/index.md)

## Assessment synthesis (work item tsk_01M9K2KSDZM9KEN6GPX2FS5BY5)

- Assessment ID: `assessment_01M9K30CC81ARSZ7R8R1497N2R` (subject: assessment Stage `tsk_01M9K2TCZJQSQY2G7WNZEVNQ93`), scanned at `8415738427c9768a275e8e32c9c583fd08c668fe`, target net10.0.
- Coverage accepted: 143 picked projects, 143 assessed, 0 partial, 0 failed, 0 reused. Resolved projects outside the picked list: none (0 cross-repo edges, 0 unresolved references).
- Not in the assessment: `src/Stats.Warehouse/Stats.Warehouse.sqlproj` (SSDT, no TFM). It is not retargeted and needs a separate decision (keep as is, or move to Microsoft.Build.Sql).
- The earlier assessment (commit 29a8888) was context only and is replaced by this refresh.
- Findings: 138 of 143 projects need upgrade; 191 required and 163 potential findings; 41 incompatible and 24 upgrade-recommended packages (see [packages](assessment/nuget/aggregate-packages.md)).

### Blockers

- **System.Web / ASP.NET MVC (about 67% of all issues).** `src/NuGetGallery` (non-SDK, 8,591 issues, 47 projects in its closure) and `src/NuGetCDNRedirect` (non-SDK, High) cannot retarget without a port. `NuGetGallery.Services` (Medium) shares System.Web types.
- **Legacy non-SDK format.** The two web hosts must be converted to SDK style before retargeting.
- **System.Data.SqlClient.** Present in 6 project files and 46 source files; `Microsoft.Data.SqlClient` is used in none today.
- **Entity Framework 6.** Referenced by 7 project files, with no .NET 10 EF6 path other than `EntityFramework` 6.5.x on .NET Core; the data layer needs a decision.
- **Other incompatible families:** OWIN/Katana (`NuGet.Services.Owin`), WCF Data Services/OData v3, WIF/claims APIs, `BinaryFormatter`/AppDomain use, binding redirects (13 issues in 2 projects).

### Proposed waves (dependency-first, for the planning Stage to confirm)

1. Build baseline: global.json 10.0.x SDK, Directory.* props, CI definitions, SDK-style conversion of the two hosts (no retarget).
2. Foundation libraries: Contracts, Configuration, KeyVault, Logging, Storage, Sql, Entities and similar leaf libraries, with their tests.
3. Mid-tier services: Validation, Messaging, AzureSearch, V3, Catalog, NuGetGallery.Core and Services, with their tests.
4. Jobs and console tools: Ng, validation jobs, Stats.*, Gallery.Maintenance and the rest of the executables.
5. Web hosts: NuGetGallery, NuGetCDNRedirect, then the OWIN projects.
6. Functional tests, Aspire AppHost, SSDT project handling, and final validation.

### Open decisions (recommendation first)

1. **ASP.NET MVC host port strategy**: incremental port with SystemWebAdapters and YARP (recommended, because of the size of NuGetGallery) or a full ASP.NET Core port. Applies to NuGetGallery and NuGetCDNRedirect.
2. **netstandard targets**: drop `netstandard2.0/2.1` and target `net10.0` only (recommended, since no non-.NET consumers are known) or keep `netstandard2.x;net10.0` for libraries.
3. **System.Data.SqlClient strategy**: migrate to Microsoft.Data.SqlClient across the repository (recommended; note the encrypt-by-default connection string change) or keep it only behind the EF6 layer.
4. **Entity Framework 6**: stay on EF6 for .NET 10 (recommended for scope) or move to EF Core.
5. **SSDT project** `Stats.Warehouse.sqlproj`: leave unchanged (recommended) or convert to an SDK-style SQL project.
6. **Wave ordering**: confirm the order above and the checkpoint before the web host wave.

### Limitations

- Static scan: property-driven TFMs and conditional imports are evaluated by the scanner only; behavioural changes (e.g. `System.Uri`, 3,923 flagged) need runtime tests.

