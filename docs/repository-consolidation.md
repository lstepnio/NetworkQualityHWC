# Repository consolidation

NetworkQualityHWC is the canonical repository for Android (root), Go API
(`backend/`), SvelteKit UI (`dashboard/`) and API schema (`contract/`).
The imported defaults were captured on November 30, 2026. Both previous
consumer pins matched contract v2.3.1. Contract changes now ship with the
consumers in one PR; `backend/contract` links to the shared root directory.

Original commit IDs remain intact through merge parents. Every source
branch is preserved as `archive/backend/*`, `archive/dashboard/*`, or
`archive/contract/*`. Original tags are namespaced `backend/*`,
`dashboard/*`, and `contract/*` to avoid Android release collisions.
Archived refs retain the original standalone layouts and may reference
the former contract submodule. Use current main for an independent clone.

Root workflows build/test Android, build/vet/test Go, check/build Svelte,
and lint/bundle the contract and parse fixture JSON. Backend tests create
one ephemeral PostgreSQL container at a time with Ryuk disabled. No
production deployment or device installation is part of this migration.
The existing dev Compose configuration is retained, not launched here.

Android release tags and APK URLs stay unchanged. Future backend releases
use `backend/vX.Y.Z` and `ghcr.io/lstepnio/networkqualityhwc-backend:X.Y.Z`.
The existing Compose file remains pinned to its previous published image
until a separately verified backend release is available.

Before deleting the source repositories, preserve mirror clones, verified
Git bundles, GitHub metadata, discussions and release assets under the
local Development/.repo-backups/networkquality-20261130 directory. Source
GitHub metadata is also retained under `docs/repository-archives/`.
Repository deletion cannot retain original GitHub issue/PR URLs or Actions
run URLs. Source releases are copied with component-prefixed tags. Source
repositories had no Actions secrets/variables/environments to migrate.
