# Northwind Financial — monorepo

This repository is an [npm workspaces](https://docs.npmjs.com/cli/using-npm/workspaces) monorepo orchestrated with [Turborepo](https://turbo.build/). Shared packages live under `packages/`; customer- and internal-facing Next.js channels live under `apps/`.

## Prerequisites

- Node.js 18 or later
- npm 9+ (workspaces)

## Setup

From the repository root:

```bash
npm install
```

## Build everything

```bash
npm run build
```

## Develop

Run every workspace `dev` script (package watchers and all three apps):

```bash
npm run dev
```

Run a single channel (ports are fixed per app):

```bash
npm run dev --workspace=consumer-banking
npm run dev --workspace=advisor-workbench
npm run dev --workspace=fraud-operations-center
```

| App | Port | Role |
|-----|------|------|
| `consumer-banking` | 3000 | Retail digital banking shell |
| `advisor-workbench` | 3001 | Advisor / wealth desktop shell |
| `fraud-operations-center` | 3002 | Fraud & AML investigations shell |

## Workspace layout

| Path | Package | Role |
|------|---------|------|
| `packages/utils` | `@repo/utils` | `formatDate`, `cn`, `cva` |
| `packages/ui` | `@repo/ui` | `Button`, `Card` (Tailwind) |
| `packages/retail-payments` | `@repo/retail-payments` | `PostedTransactionRow` (`@repo/ui` + `@repo/utils`) |
| `packages/client-360` | `@repo/client-360` | `AdvisorHouseholdSnapshot` (`@repo/ui`) |
| `packages/investigations-queue` | `@repo/investigations-queue` | `EscalatedCaseCard` (`@repo/ui` + `@repo/utils`) |
| `apps/consumer-banking` | `consumer-banking` | Assembles `@repo/retail-payments` |
| `apps/advisor-workbench` | `advisor-workbench` | Assembles `@repo/client-360` |
| `apps/fraud-operations-center` | `fraud-operations-center` | Assembles `@repo/investigations-queue` |

Apps are thin assemblies: they configure Tailwind content paths for shared UI sources and render feature packages instead of duplicating widgets locally.

## Package naming

Internal imports use the `@repo/*` scope so application code reads like published libraries while resolving to local workspace folders.
