# Local CLI container

This repository's container runs Specify itself; it is separate from the Docker agent integration. Build and verify it locally:

```sh
docker build -t specify-cli:local .
docker run --rm specify-cli:local --help
```

The checkout is baked into the image at build time. For a CLI command that only reads the working project, use `docker run --rm --mount type=bind,source="$PWD",target=/project,readonly specify-cli:local --help`. To run supported project-writing commands, mount only the intended project writable and run with your UID/GID; configure Git and any coding tools separately. No credentials are built into the image.

CI runs the Docker help smoke test in addition to the upstream test matrix. The existing PyPI workflow is manually dispatched; this change adds no publishing credentials, activates no hosting, and does not change upstream release automation.
