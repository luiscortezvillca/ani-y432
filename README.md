# GitConnections Startup Template

Full-stack monorepo template with **Next.js** + **NestJS** + **Prisma** + **GraphQL** + **Turborepo**.

## Stack

| Layer    | Tech                       |
| -------- | -------------------------- |
| Frontend | Next.js 16, Tailwind CSS 4 |
| Backend  | NestJS 11, Apollo Server 5 |
| Database | PostgreSQL 17, Prisma 6    |
| Cache    | Redis 7                    |
| Monorepo | Turborepo, pnpm workspaces |

## Prerequisites

Make sure you have the following installed before starting:

- [Node.js](https://nodejs.org/) (v20+)
- [pnpm](https://pnpm.io/) (v10+) — `npm install -g pnpm`
- [Docker](https://www.docker.com/) and Docker Compose — for PostgreSQL and Redis

## Quick Start

### 1. Clone and install dependencies

```bash
git clone <repo-url>
cd <repo-name>
pnpm install
```

### 2. Setup environment variables

```bash
pnpm setup:env
```

This generates a `.env` file from `.env.example` with:

- `APP_NAME` (camelCase from repo name)
- `COMPOSE_PROJECT_NAME` (lowercase)
- `POSTGRES_DB` (repo_name_db)
- `POSTGRES_PASSWORD` (auto-generated, 32 chars)
- Symlinks `apps/backend/.env` → root `.env`

> If you prefer to configure manually, copy `.env.example` to `.env` and fill in the values.

### 3. Start PostgreSQL and Redis

Make sure Docker is installed and running. You can verify with:

```bash
docker --version
docker compose version
```

> If you don't have Docker installed, follow the official guide: https://docs.docker.com/get-started/get-docker/

Then start the database services:

```bash
docker compose up -d postgres redis
```

This starts:

- **PostgreSQL 17** on port `5432`
- **Redis 7** on port `6379`

Verify they're running:

```bash
docker compose ps
```

### 4. Create the database and run migrations

```bash
pnpm --filter backend prisma:migrate
```

Optionally, open Prisma Studio to inspect the database:

```bash
pnpm --filter backend prisma:studio
```

### 5. Build the project

```bash
pnpm build
```

### 6. Start development

```bash
pnpm dev
```

This starts both apps in parallel:

- **Web** (Next.js) → http://localhost:3000
- **Backend** (NestJS) → http://localhost:4000

## URLs

| Service            | URL                                                           |
| ------------------ | ------------------------------------------------------------- |
| Web (Next.js)      | http://localhost:3000                                         |
| Backend (NestJS)   | http://localhost:4000                                         |
| REST API Docs      | http://localhost:4000/docs                                    |
| GraphQL Playground | http://localhost:4000/graphql                                 |
| Prisma Studio      | http://localhost:5555 (`pnpm --filter backend prisma:studio`) |

## Project Structure

```
apps/
  backend/       NestJS API (REST + GraphQL)
  web/           Next.js frontend
packages/
  shared/        Shared types and constants
  eslint-config/ Shared ESLint configurations
  tsconfig/      Shared TypeScript configurations
scripts/
  page-empty.sh      Reset web page to blank slate
  page-landing.sh    Restore landing page with components
  modules-empty.sh   Remove hello demo modules
  modules-hello.sh   Restore hello demo modules
```

## Customizing for Your Project

1. Replace `gitconnections` / `@gitconnections` with your project name in all `package.json` files
2. Run `pnpm setup:env` — it auto-configures `APP_NAME`, `COMPOSE_PROJECT_NAME`, `POSTGRES_DB`, and generates a secure `POSTGRES_PASSWORD` based on the repo name
3. Update `packages/shared/src/constants.ts`
4. Replace `apps/web/src/app/favicon.ico` with your favicon
5. Reset the template to a clean state:
   ```bash
   pnpm page:empty              # Remove landing page and components
   pnpm modules:empty           # Remove hello demo modules
   ```
   Then manually remove the `HelloPost` model from `apps/backend/prisma/schema.prisma` and run:
   ```bash
   pnpm --filter backend prisma:migrate
   ```
6. Run `pnpm install` to update the lockfile

## Scripts

```bash
# Development
pnpm dev              # Start all apps
pnpm build            # Build all apps
pnpm lint             # Lint all apps
pnpm format           # Format all files with Prettier
pnpm clean            # Remove all node_modules and build artifacts
pnpm setup:env            # Generate .env with auto-config + backend symlink

# Web page templates
pnpm page:empty       # Reset page to blank slate (removes landing components)
pnpm page:landing     # Restore landing page with all components

# Backend demo modules
pnpm modules:empty    # Remove hello modules (checks for custom work first)
pnpm modules:hello    # Restore hello demo modules (REST, GraphQL, Prisma)
```

## UI Component Registry

This project uses [ignition-ui](https://github.com/gitconnections/ignition-ui) as a custom shadcn registry for UI components and landing page blocks.

```bash
# Install a component
pnpm --filter web ui:add @ignition-ui/hero-section

# Available components list
# https://github.com/gitconnections/ignition-ui#readme
```

## License

This is a **commercial product** by [GitConnections](https://gitconnections.dev). All rights reserved.

- You may use this template for your own projects after purchasing a license.
- Redistribution, resale, or sharing of this template (modified or unmodified) is strictly prohibited.
- Unauthorized distribution is a violation of the license terms.

For licensing inquiries: oscarkortez@gmail.com
