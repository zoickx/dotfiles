---
name: okf
description: "Work with Open Knowledge Format (OKF) v0.1 knowledge bundles: create, inspect, edit, validate, or consume directory trees of Markdown concept documents with YAML frontmatter, index.md files, log.md files, citations, and bundle-relative cross-links. Use when the user mentions OKF, Open Knowledge Format, knowledge bundles, concept documents, OKF repositories, or asks to structure knowledge for agent-readable exchange."
---
# OKF

<!-- okf_spec: {"github_api":"https://api.github.com/repos/GoogleCloudPlatform/knowledge-catalog/contents/okf/SPEC.md?ref=main","raw_url":"https://raw.githubusercontent.com/GoogleCloudPlatform/knowledge-catalog/main/okf/SPEC.md","version":"0.1"} -->

Skill for Open Knowledge Format (OKF) v0.1 draft bundles: self-contained Markdown dir trees, human- and agent-readable knowledge.

## Core Model

- Bundle: dir tree, zip, tarball, or repo subtree exchanged.
- Concept: every non-reserved `.md` file.
- Concept ID: bundle-relative path minus `.md`.
- Reserved files: `index.md`, `log.md` at any dir level.
- Relationships: ordinary Markdown links. Prefer absolute bundle-relative links like `/tables/orders.md`; use relative when clearer.
- Philosophy: simple files, structural Markdown, explicit metadata. No hidden stores, registries, SDKs, fixed taxonomy.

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

- Organize dirs by producer's domain.
- Use git when possible: history, attribution, diffs.
- `index.md` and `log.md` are not concepts.

## Concept Documents

Each concept doc = UTF-8 Markdown: YAML frontmatter then Markdown body.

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

- Required: `type`, non-empty descriptive string. E.g. `BigQuery Table`, `API Endpoint`, `Metric`, `Playbook`, `Reference`.
- Recommended when known: `title`, `description`, `resource`, `tags`, `timestamp`.
- Producer-defined keys allowed. Preserve unknown keys when editing.
- `description`: one sentence.
- Refresh `timestamp` only for meaningful content changes.

Body:

- Standard Markdown: headings, lists, tables, fenced code.
- No body section required.
- Conventional sections: `# Schema`, `# Examples`, `# Citations`.
- Add `# Citations` for sourced claims. Numbered links to URLs, bundle-relative paths, or bundled reference files.

## Index Files

`index.md` = navigation + progressive disclosure.

- Usually no frontmatter.
- Root `index.md` may declare only `okf_version: "0.1"`.
- Group links under headings.
- Include descriptions when available.
- Link subdirs when useful.
- Generate/synthesize missing indexes when helpful.

```markdown
# Tables

* [Orders](orders.md) - One row per completed customer order.
* [Customers](customers.md) - One row per customer account.
```

## Log Files

`log.md` = chronological dir-scoped history.

- Newest first.
- ISO date headings: `## YYYY-MM-DD`.
- Labels like `**Update**`, `**Creation**`, `**Deprecation**` are conventions.

```markdown
# Directory Update Log

## 2026-05-22

* **Update**: Added [Customer Metrics](/tables/customer-metrics.md).
```

## Workflows

Creating/expanding:

1. Choose bundle root.
2. Create domain-shaped dirs.
3. One concept per knowledge unit.
4. Add required `type` + known recommended frontmatter.
5. Write structural Markdown.
6. Add links + citations.
7. Refresh relevant `index.md` and `log.md`.
8. Validate before finishing.

Reading:

1. Locate bundle root.
2. Read root `index.md` first when present.
3. Traverse indexes before individual concepts when possible.
4. Parse frontmatter and body separately.
5. Use metadata for routing + summaries.
6. Follow links for local context.
7. Preserve citations.

Editing:

- Preserve unknown frontmatter keys + existing formatting where practical.
- Preserve concept IDs unless user asks to reorganize paths.
- Update links when moving/renaming concepts.
- Prefer absolute bundle-relative links for stability.
- Update indexes after adding, removing, renaming, or changing descriptions.
- Add log entries for material edits when bundle uses logs.

## Validation

Conformant OKF v0.1 bundles have:

- Parseable YAML frontmatter on every concept.
- Non-empty `type` on every concept.
- `index.md` follows index conventions when present.
- `log.md` uses `YYYY-MM-DD` headings when present.

Do not reject bundles for:

- Missing optional frontmatter.
- Unknown `type` values.
- Unknown frontmatter keys.
- Broken links.
- Missing indexes.

When consuming, degrade gracefully. When authoring, keep content minimal, explicit, easy to traverse.