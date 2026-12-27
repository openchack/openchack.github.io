---
title: xscan
description: "xscan is a security scanner for Crossplane: it finds misconfigurations in CI, rendered compositions and live clusters."
weight: 1
brand:
  # xscan's name is drawn, so the title shows its logo files (mark and
  # name), in Ink on light and Mist on dark, as the brand page says.
  logoLight: https://xscan.openchack.com/images/xscan-logo.svg
  logoDark: https://xscan.openchack.com/images/xscan-logo-dark.svg
  # The title links to xscan's own site, its home page.
  home: https://xscan.openchack.com/
---

# xscan

[![CI](https://github.com/openchack/xscan/actions/workflows/ci.yml/badge.svg)](https://github.com/openchack/xscan/actions/workflows/ci.yml)
[![Release](https://github.com/openchack/xscan/actions/workflows/release.yml/badge.svg)](https://github.com/openchack/xscan/releases/latest)
[![Coverage](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/openchack/xscan/badges/coverage.json)](https://github.com/openchack/xscan/actions/workflows/ci.yml)
[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/openchack/xscan/badge)](https://scorecard.dev/viewer/?uri=github.com/openchack/xscan)
[![License: Apache-2.0](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](https://github.com/openchack/xscan/blob/main/LICENSE)

**Security scanner for Crossplane.** xscan checks Crossplane managed resources (AWS, Azure, GCP), provider credentials, Helm releases, Vault mounts and everyday Kubernetes objects against built-in security rules.

It runs in three places:

- **In CI:** `xscan files manifests/` scans YAML and fails the build by exit code.
- **On rendered compositions:** `crossplane render xr.yaml composition.yaml functions.yaml | xscan files -` checks what a composition actually produces.
- **In live clusters:** `xscan cluster` scans what's running, and the in-cluster controller keeps checking, with a dashboard.

It also serves its checks to AI assistants over MCP (`xscan mcp`).

- Docs: [xscan.openchack.com](https://xscan.openchack.com/)
- Get started: [Getting started](https://xscan.openchack.com/getting-started/)
- Source and releases: [github.com/openchack/xscan](https://github.com/openchack/xscan)
- What's planned and in progress: [xscan kanban](https://github.com/orgs/openchack/projects/2)
