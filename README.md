# Devcontainer Images

A collection of custom Docker images for development containers, built and published automatically via GitHub Actions.

## Available Images

| Image | Base | Key Features |
|-------|------|-------------|
| `php` | `php:8.5-cli-alpine` | Composer 2, Xdebug, intl, zip |

## Usage

Reference an image in your `.devcontainer/devcontainer.json`:

```json
{
  "image": "ghcr.io/speniti/devcontainers/php:latest"
}
```

### Available Tags

Each image is tagged with the version of the language runtime it contains:

| Tag | Example | Description |
|-----|---------|-------------|
| `latest` | `latest` | Most recent build |
| `MAJOR` | `8` | Latest build for major version |
| `MAJOR.MINOR` | `8.5` | Latest build for minor version |
| `MAJOR.MINOR.PATCH` | `8.5.7` | Exact patch version |

Images are rebuilt weekly (every Sunday) to incorporate upstream updates. If the version hasn't changed, the build is skipped.

## Local Development

Build and manage images locally using the Makefile:

```bash
make build IMAGE=php          # Build an image
make list                     # List available images
make push IMAGE=php           # Push to registry
make clean IMAGE=php          # Remove local image
make help                     # Show all available targets
```

### Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `REGISTRY` | `ghcr.io` | Container registry |
| `IMAGE` | `php` | Image name (subdirectory of `src/`) |
| `VERSION` | `latest` | Image tag |

## Adding New Images

1. Create a new directory under `src/` (e.g., `src/node/`)
2. Add a `Dockerfile`
3. Add a `.version-cmd` file containing the command to extract the runtime version (e.g., `node --print "process.versions.node"`)
4. The CI/CD pipeline will automatically discover and build the new image

## License

[MIT](LICENSE)
