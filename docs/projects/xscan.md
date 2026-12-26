---
title: xscan
description: "xscan is a security scanner for Crossplane: it finds misconfigurations in CI, rendered compositions and live clusters."
weight: 1
---

# xscan

**Security scanner for Crossplane.** xscan checks Crossplane managed resources (AWS, Azure, GCP), provider credentials, Helm releases, Vault mounts and everyday Kubernetes objects against built-in security rules.

It runs in three places:

- **In CI:** `xscan files manifests/` scans YAML and fails the build by exit code.
- **On rendered compositions:** `crossplane render xr.yaml composition.yaml functions.yaml | xscan files -` checks what a composition actually produces.
- **In live clusters:** `xscan cluster` scans what's running, and the in-cluster controller keeps checking, with a dashboard.

It also serves its checks to AI assistants over MCP (`xscan mcp`).

- Docs: [xscan.openchack.com](https://xscan.openchack.com/)
- Get started: [Getting started](https://xscan.openchack.com/getting-started/)
- Source and releases: [github.com/openchack/xscan](https://github.com/openchack/xscan)
