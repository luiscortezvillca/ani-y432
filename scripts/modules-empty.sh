#!/bin/bash
# Removes all hello modules and resets app.module to clean state
# Safety: only runs if no custom work has been done on the modules

set -e

BACKEND_DIR="apps/backend/src"
MODULES_DIR="$BACKEND_DIR/modules"

# Check if modules directory exists
if [ ! -d "$MODULES_DIR" ]; then
  echo "⚠ No modules directory found. Nothing to remove."
  exit 0
fi

# Check for non-hello modules (custom work)
NON_HELLO=$(find "$MODULES_DIR" -maxdepth 1 -mindepth 1 -type d ! -name "hello" ! -name "hello-graphql" ! -name "hello-rest-postgres" ! -name "hello-graphql-postgres" 2>/dev/null)

if [ -n "$NON_HELLO" ]; then
  echo "✗ Custom modules detected — aborting to protect your work:"
  echo "$NON_HELLO"
  exit 1
fi

# Check for uncommitted changes in modules (git tracked files modified)
if git diff --name-only -- "$MODULES_DIR" 2>/dev/null | grep -q .; then
  echo "✗ Uncommitted changes in modules — aborting to protect your work."
  echo "  Commit or stash your changes first."
  exit 1
fi

# Check if app.module.ts has non-hello imports (custom modules registered)
if grep -E "import.*from '\./modules/" "$BACKEND_DIR/app.module.ts" | grep -qv "hello"; then
  echo "✗ Custom module imports detected in app.module.ts — aborting to protect your work."
  exit 1
fi

# Safe to remove
rm -rf "$MODULES_DIR"

# Reset app.module.ts (keep core imports only)
cat > "$BACKEND_DIR/app.module.ts" << 'EOF'
import { ApolloServerPluginLandingPageLocalDefault } from '@apollo/server/plugin/landingPage/default';
import { ApolloDriver, ApolloDriverConfig } from '@nestjs/apollo';
import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { GraphQLModule } from '@nestjs/graphql';
import { join } from 'node:path';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { PrismaModule } from './prisma/prisma.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    PrismaModule,
    GraphQLModule.forRoot<ApolloDriverConfig>({
      driver: ApolloDriver,
      autoSchemaFile: join(process.cwd(), 'src/schema.gql'),
      sortSchema: true,
      playground: false,
      plugins: [ApolloServerPluginLandingPageLocalDefault()],
    }),
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
EOF

echo "✓ Hello modules removed. app.module.ts reset to clean state."
echo ""
echo "⚠ Manual steps required:"
echo "  1. Remove the HelloPost model from apps/backend/prisma/schema.prisma"
echo "  2. Run: pnpm --filter backend prisma:migrate"
