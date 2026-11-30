# fisiontv-cert-contract

The API contract between the FisionTV+ Network Certifier Android app and
the backend that ingests its results. **Source of truth** for both
projects: any payload-shape change goes here first, then propagates to the
client and server in the same pull request.

## Files

- **`openapi.yaml`** — OpenAPI 3.1 spec. Defines every endpoint, request,
  response, and schema. Both client and server validate against this.
- **`SPEC.md`** — Human-readable narrative: why each field exists, what
  the policy decisions were, what's deliberately deferred. Read this
  before changing the YAML.
- **`fixtures/`** — Example JSON payloads. CI validates them against the
  OpenAPI schemas to catch drift.
- **`CHANGELOG.md`** — What changed in each tagged release.

## Versioning

Tagged with [SemVer](https://semver.org):

- **MAJOR** — payload shape change clients must update for. Coordinate
  client + server roll-out.
- **MINOR** — field additions; clients ignore unknown fields, so old
  clients keep working against a new spec.
- **PATCH** — wording / clarifications / fixture updates without payload
  changes.

The shared `contract/` directory is tracked in NetworkQualityHWC.
Edit it alongside client and server changes. Historical releases are
available as `contract/vX.Y.Z` tags; no submodule checkout is needed.

## Validating the spec

```bash
# Lint the OpenAPI spec
npx --yes @redocly/cli@latest lint openapi.yaml

# Validate fixtures against their schemas
npx --yes ajv-cli validate \
  -s openapi.yaml \
  -d fixtures/cert-config.example.json \
  --spec=draft2020 --strict=false
```

CI (`../.github/workflows/contract-validate.yml`) lints and bundles the spec
and validates that every fixture parses as JSON on every PR.

## Generating clients

This repo intentionally does not publish generated SDKs; both consumer
projects validate hand-written types against the spec in CI rather than
codegen them. If you need a quick scratch client (curl-style):

```bash
npx --yes @openapitools/openapi-generator-cli generate \
  -i openapi.yaml -g python -o /tmp/fisiontv-py
```

## Contributing

1. Edit `openapi.yaml`. Update `SPEC.md` if intent or policy changed.
2. Update / add `fixtures/` so CI validates the new shape.
3. Add a `## [Unreleased]` entry in `CHANGELOG.md` describing the change.
4. PR. CI must pass (lint + fixture validation).
5. After merge, tag the new version and update CHANGELOG.

## License

Proprietary — Hotwire Communications. See `LICENSE`.
