# GitConnections

Turborepo monorepo: `apps/backend` (NestJS), `apps/web` (Next.js), `packages/*` (shared configs).

## Commands

- Prisma commands require filter: `pnpm --filter backend prisma:migrate`

## Conventions

- Single quotes, trailing commas, 100 char print width (see `.prettierrc`)
- Backend uses SWC compiler (`nest-cli.json`)
- `metadata.ts` and `schema.gql` are auto-generated — excluded from tsconfig and git
- Backend `.env` is a symlink to root `.env`
- Port 3000 = web, Port 4000 = backend

## References

- SVG logos: https://svgl.app/
- Next.js docs: https://nextjs.org/
- UI inspiration: https://konstantinlebedev.com
