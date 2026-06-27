---
name: okf
description: "Work with Open Knowledge Format (OKF) v0.1 knowledge bundles: create, inspect, edit, validate, or consume directory trees of Markdown concept documents with YAML frontmatter, index.md files, log.md files, citations, and bundle-relative cross-links. Use when the user mentions OKF, Open Knowledge Format, knowledge bundles, concept documents, OKF repositories, or asks to structure knowledge for agent-readable exchange."
---

# OKF

<!-- okf_spec: {"github_api":"https://api.github.com/repos/GoogleCloudPlatform/knowledge-catalog/contents/okf/SPEC.md?ref=main","raw_url":"https://raw.githubusercontent.com/GoogleCloudPlatform/knowledge-catalog/main/okf/SPEC.md","version":"0.1"} -->

Use this skill for Open Knowledge Format (OKF) v0.1 draft bundles: self-contained Markdown directory trees for human-readable and agent-readable knowledge.

## Core Model

- Bundle: the directory tree, zip, tarball, or repo subtree being exchanged.
- Concept: every non-reserved `.md` file.
- Concept ID: bundle-relative path without `.md`.
- Reserved files: `index.md` and `log.md` at any directory level.
- Relationships: ordinary Markdown links. Prefer absolute bundle-relative links, such as `/tables/orders.md`; use relative links when clearer.
- Philosophy: simple files, structural Markdown, explicit metadata, no hidden stores, registries, SDKs, or fixed taxonomy.

## Bundle Shape

```text
bundle/
├── index.md
├── log.md
├── concept.md
└── group/
    ├── index.md
    └── concept.md
```

- Organize directories by the producer's domain.
- Use git when possible for history, attribution, and diffs.
- Do not treat `index.md` or `log.md` as concepts.

## Concept Documents

Every concept document is UTF-8 Markdown with YAML frontmatter followed by a Markdown body.

```markdown
---
type: BigQuery Table
title: Orders
description: One row per completed customer order.
resource: https://console.cloud.google.com/bigquery?p=acme&d=sales&t=orders
tags: [sales, orders]
timestamp: 2026-05-28T00:00:00Z
---

# Schema

| Column | Type | Description |
|---|---|---|
| `order_id` | STRING | Unique order identifier. |
| `customer_id` | STRING | FK to [customers](/tables/customers.md). |

# Citations

[1] [BigQuery table schema](https://console.cloud.google.com/bigquery?p=acme&d=sales&t=orders)
```

Frontmatter:

- Required: `type`, a non-empty descriptive string. Examples: `BigQuery Table`, `API Endpoint`, `Metric`, `Playbook`, `Reference`.
- Recommended when known: `title`, `description`, `resource`, `tags`, `timestamp`.
- Producer-defined keys are allowed. Preserve unknown keys when editing.
- Keep `description` to one sentence.
- Refresh `timestamp` only for meaningful content changes.

Body:

- Use standard Markdown: headings, lists, tables, fenced code.
- No body section is required.
- Conventional sections: `# Schema`, `# Examples`, `# Citations`.
- Add `# Citations` for sourced claims. Use numbered links to URLs, bundle-relative paths, or bundled reference files.

## Index Files

Use `index.md` for navigation and progressive disclosure.

- Usually no frontmatter.
- Root `index.md` may declare only `okf_version: "0.1"` in frontmatter.
- Group links under headings.
- Include descriptions when available.
- Link subdirectories when useful.
- Generate or synthesize missing indexes when helpful.

```markdown
# Tables

* [Orders](orders.md) - One row per completed customer order.
* [Customers](customers.md) - One row per customer account.
```

## Log Files

Use `log.md` for chronological directory-scoped history.

- Newest entries first.
- Use ISO date headings: `## YYYY-MM-DD`.
- Labels such as `**Update**`, `**Creation**`, and `**Deprecation**` are conventions.

```markdown
# Directory Update Log

## 2026-05-22

* **Update**: Added [Customer Metrics](/tables/customer-metrics.md).
```

## Workflows

Creating or expanding:

1. Choose the bundle root.
2. Create domain-shaped directories.
3. Create one concept per knowledge unit.
4. Add required `type` and known recommended frontmatter.
5. Write structural Markdown.
6. Add links and citations.
7. Refresh relevant `index.md` and `log.md` files.
8. Validate before finishing.

Reading:

1. Locate the bundle root.
2. Read root `index.md` first when present.
3. Traverse indexes before individual concepts when possible.
4. Parse frontmatter and body separately.
5. Use metadata for routing and summaries.
6. Follow links for local context.
7. Preserve citations.

Editing:

- Preserve unknown frontmatter keys and existing formatting where practical.
- Preserve concept IDs unless the user asks to reorganize paths.
- Update links when moving or renaming concepts.
- Prefer absolute bundle-relative links for stability.
- Update indexes after adding, removing, renaming, or changing descriptions.
- Add log entries for material edits when the bundle uses logs.

## Validation

Conformant OKF v0.1 bundles have:

- Parseable YAML frontmatter on every concept.
- Non-empty `type` on every concept.
- `index.md` files that follow the index conventions when present.
- `log.md` files that use `YYYY-MM-DD` headings when present.

Do not reject bundles for:

- Missing optional frontmatter.
- Unknown `type` values.
- Unknown frontmatter keys.
- Broken links.
- Missing indexes.

When consuming, degrade gracefully. When authoring, keep content minimal, explicit, and easy to traverse.
