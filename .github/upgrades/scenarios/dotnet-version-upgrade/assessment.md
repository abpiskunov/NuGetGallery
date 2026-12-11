# Projects and dependencies analysis

> [!WARNING]
> **Partial coverage. Do not treat this as a complete assessment.**
>
> This folder was rendered from scan `assessment_01M9H85J75Y3VV8YMQ651ND26R` at commit `8415738427c9`. That scan published all 143 projects, but code analysis ran without restored packages, so only 1 project (NuGetGallery.AppHost.Config) is complete. The other 142 are partial.
>
> - The package, project-file and feature findings are reliable.
> - The API counts below are **lower bounds**. They do not include the APIs of unresolved package references.
>
> Two rescans with all solutions restored (`assessment_01M9H8Y2JMTK758CNKGKHWBYJ4` and `assessment_01M9HAY15BYW0FJZ15GB2BPV0E`, at commit `3e56ee7`) published only 30 of the 143 projects. Each time, Studio rejected the publication batch because three findings (Api.0001 and Api.0002) at `src/NuGetGallery/Controllers/ApiController.cs:538` carry a 19,980-byte snippet, which exceeds the 16,384-byte limit. This is a Studio tool defect.
>
> Re-render this folder after the defect is fixed and a complete rescan is published.

This document provides an overview of the projects and their dependencies in the context of upgrading to .NETCoreApp,Version=v10.0.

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

