# Projects and dependencies analysis

> **Coverage notice.** This folder was rendered from assessment `assessment_01M9HBS52DZNNA59AFR0J4CZGK` at commit `99a1ae665`. All 143 projects are published, but code analysis is complete for only 31 of them. The other 112 are *partial*: their package, project, binding and feature findings are reliable, but their API counts are **lower bounds**.
>
> The cause is a Studio publication defect. A full-compile rescan is refused at batch 3 because one finding snippet, at `src/NuGetGallery/Controllers/ApiController.cs:538`, is 19,980 bytes and the limit is 16,384. Rescan with `refresh=true` once that defect is fixed.
>
> Restoring `src/NuGetGallery/NuGetGallery.csproj` also fails by default with NU1903: HtmlSanitizer 9.0.892 has a high-severity advisory and the build treats that warning as an error.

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
| Total Code Files with Incidents | 880 |  |
| Total Lines of Code | 385001 |  |
| Total Number of Issues | 13153 |  |
| Proposed Target Framework | net10.0, net472;netstandard2.0;net10.0, net472;netstandard2.1;net10.0 |  |
| Estimated LOC to modify | 12836+ | at least 3.3% of codebase |

### Projects Compatibility

| Difficulty | Projects | Percentage |
| :--- | :---: | :---: |
| 🔴 High | 2 | 1.4% |
| 🟡 Medium | 1 | 0.7% |
| 🟢 Low | 135 | 94.4% |
| ✅ None | 5 | 3.5% |
| ***Total Projects*** | ***143*** | ***100%*** |

🧪 **Test Coverage** — 82 of these projects are risky enough to add behavior-locking tests before upgrading, to catch regressions the upgrade may introduce. Requires the **dotnet-test** plugin. The per-project breakdown is in [the project inventory](assessment/projects/index.md).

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
| 🔴 Binary Incompatible | 7650 | High - Require code changes |
| 🟡 Source Incompatible | 1660 | Medium - Needs re-compilation and potential conflicting API error fixing |
| 🔵 Behavioral change | 3526 | Low - Behavioral changes that may require testing at runtime |
| ✅ Compatible | 251974 |  |
| ***Total APIs Analyzed*** | ***264810*** |  |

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
| ASP.NET Framework (System.Web) | 8668 | 67.5% | Legacy ASP.NET Framework APIs for web applications (System.Web.*) that don't exist in ASP.NET Core due to architectural differences. ASP.NET Core represents a complete redesign of the web framework. Migrate to ASP.NET Core equivalents or consider System.Web.Adapters package for compatibility. |
| Legacy Configuration System | 46 | 0.4% | Legacy XML-based configuration system (app.config/web.config) that has been replaced by a more flexible configuration model in .NET Core. The old system was rigid and XML-based. Migrate to Microsoft.Extensions.Configuration with JSON/environment variables; use System.Configuration.ConfigurationManager NuGet package as interim bridge if needed. |
| WCF Client APIs | 45 | 0.4% | WCF client-side APIs for building service clients that communicate with WCF services. These APIs are available as exact equivalents via NuGet packages - add System.ServiceModel.* NuGet packages (System.ServiceModel.Http, System.ServiceModel.Primitives, System.ServiceModel.NetTcp, etc.) |
| WCF Data Services | 24 | 0.2% | WCF Data Services (OData) APIs for exposing data through OData endpoints that are not supported in .NET Core/.NET. WCF Data Services provided OData v1-v3 support but is obsolete. Migrate to OData v4+ libraries or ASP.NET Core OData. |
| Legacy Cryptography | 14 | 0.1% | Obsolete or insecure cryptographic algorithms that have been deprecated for security reasons. These algorithms are no longer considered secure by modern standards. Migrate to modern cryptographic APIs using secure algorithms. |
| Deprecated Remoting & Serialization | 8 | 0.1% | Legacy .NET Remoting, BinaryFormatter, and related serialization APIs that are deprecated and removed for security reasons. Remoting provided distributed object communication but had significant security vulnerabilities. Migrate to gRPC, HTTP APIs, or modern serialization (System.Text.Json, protobuf). |
| IdentityModel & Claims-based Security | 2 | 0.0% | Windows Identity Foundation (WIF), SAML, and claims-based authentication APIs that have been replaced by modern identity libraries. WIF was the original identity framework for .NET Framework. Migrate to Microsoft.IdentityModel.* packages (modern identity stack). |
| AppDomain APIs | 1 | 0.0% | AppDomain-related APIs that are unsupported in .NET Core due to architectural changes. AppDomains were used for isolation but have been replaced by AssemblyLoadContext API for loading assemblies. Most AppDomain scenarios are not supported; redesign application isolation approach. |

### Most Frequent API Issues

| API | Count | Percentage | Category |
| :--- | :---: | :---: | :--- |
| T:System.Uri | 2704 | 21.1% | Behavioral Change |
| T:System.Web.Mvc.ActionResult | 389 | 3.0% | Binary Incompatible |
| M:System.Uri.#ctor(System.String) | 370 | 2.9% | Behavioral Change |
| T:System.Web.Mvc.JsonResult | 324 | 2.5% | Binary Incompatible |
| T:System.Web.Mvc.UrlHelper | 287 | 2.2% | Binary Incompatible |
| P:System.Uri.AbsoluteUri | 187 | 1.5% | Behavioral Change |
| T:System.Web.HttpContextBase | 174 | 1.4% | Source Incompatible |
| T:System.Web.Mvc.ViewResult | 136 | 1.1% | Binary Incompatible |
| T:System.Web.Routing.Route | 132 | 1.0% | Binary Incompatible |
| T:System.Web.Mvc.JsonRequestBehavior | 130 | 1.0% | Binary Incompatible |

The table above is the top 10. See [the complete list](assessment/api-issues/most-frequent-api-issues.md) for every affected API.

## Detailed Reports

- [Aggregate NuGet packages details](assessment/nuget/aggregate-packages.md)
- [Most Frequent API Issues (complete list)](assessment/api-issues/most-frequent-api-issues.md)

### Project Details

- [All 143 projects](assessment/projects/index.md)

