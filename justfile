# reservahq.org — task runner (loads .env when present)
set dotenv-load

default:
    @just --list

install:
    pnpm install

dev:
    pnpm dev

typecheck:
    pnpm typecheck

build:
    pnpm build

preview:
    pnpm preview

# Build and publish dist to Cloudflare Pages (production branch).
deploy: build
    pnpm exec wrangler pages deploy dist --project-name=reservahq-org --branch=main

# Upload existing dist without rebuilding.
deploy-pages:
    pnpm exec wrangler pages deploy dist --project-name=reservahq-org --branch=main

cf-whoami:
    pnpm exec wrangler whoami