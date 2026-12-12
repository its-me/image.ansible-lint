# ansible-lint container images

> [!WARNING]
> **Deprecated.** These images are replaced by the `lint` tags of the [ansible image](https://github.com/its-me/image.ansible), which follow the same ansible-lint releases on top of the project's ansible-core image. Please switch to them:
>
> | Here | Use instead |
> |------|-------------|
> | `latest` | [`ghcr.io/its-me/ansible:lint`](https://ghcr.io/its-me/ansible) |
> | `<version>` (e.g. `26.11.1`) | `ghcr.io/its-me/ansible:lint-<version>` (e.g. `lint-26.11.1`) |

[ansible-lint](https://github.com/ansible/ansible-lint), the linter for Ansible playbooks, roles and collections, packaged as a multi-arch container image. Built on the official `python:alpine` image with `git` and `openssh-client` included, and rebuilt for every upstream release.

## Usage

```
docker run --rm -v "$PWD:/work" -w /work ghcr.io/its-me/ansible-lint:latest playbook.yml
```

## Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest ansible-lint release |
| `<version>` | Specific ansible-lint release (e.g. `26.11.1`) |

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

| Registry | Image |
|----------|-------|
| GitHub Container Registry | [`ghcr.io/its-me/ansible-lint`](https://ghcr.io/its-me/ansible-lint) |
| Docker Hub | [`1tsme/ansible-lint`](https://hub.docker.com/r/1tsme/ansible-lint) |
| Quay.io | [`quay.io/itsme/ansible-lint`](https://quay.io/repository/itsme/ansible-lint) |

## How it's built

- A daily check (00:00 UTC) dispatches the release workflow for every stable [ansible-lint release](https://github.com/ansible/ansible-lint/releases) that has no tag in this repository yet
- The release workflow builds each platform, pushes it by digest to GHCR, assembles a multi-arch manifest, then copies it to Docker Hub and Quay.io
- The repository tag is created once the release is published everywhere, so a failed release is retried by the next check
- `latest` only moves when the built version is the newest upstream release

## License

[MIT](LICENSE)
