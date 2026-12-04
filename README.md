# tactiq-negotiation-engine

An AI system that analyses unfamiliar negotiation scenarios, retrieves supporting knowledge, develops strategies, evaluates alternatives and produces actionable recommendations.

This repository is a Yarn workspaces monorepo.

```
negotiation-intelligence-engine/
├── apps/
│   ├── web/                 # Next.js + TypeScript
│   └── api/                 # Node.js + TypeScript
├── services/
│   └── ai-engine/           # Python: RAG + LangGraph
├── packages/
│   └── shared/              # Shared types, schemas
├── infrastructure/
│   ├── docker/
│   └── deployment/
├── docs/
│   ├── architecture/
│   └── evaluations/
├── .env.example
├── docker-compose.yml
└── README.md
```

## Requirements

- Node.js 24
- Yarn 4 (pinned via `packageManager`; run commands with `yarn`)
- Python 3.11+ for `services/ai-engine`

## Install

```bash
yarn install
```

Copy environment defaults when you need them:

```bash
cp .env.example .env
```

## Scripts

```bash
yarn dev:web   # Next.js app on http://localhost:3000
yarn dev:api   # API on http://localhost:4000
yarn build     # Build shared, api, and web
```

`services/ai-engine` declares its Python dependencies in `pyproject.toml`. Install that environment separately when you start work on the RAG and LangGraph service.

## Packages

| Path | Name | Stack |
| --- | --- | --- |
| `apps/web` | `@nie/web` | Next.js, React, TypeScript |
| `apps/api` | `@nie/api` | Node.js, Express, TypeScript |
| `packages/shared` | `@nie/shared` | Shared types and Zod schemas |
| `services/ai-engine` | `ai-engine` | Python package for RAG and LangGraph |
