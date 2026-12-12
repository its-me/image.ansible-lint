<!-- DEPRECATED, use 1tsme/ansible:lint instead. ansible-lint container images -->

# ansible-lint container images

> **Deprecated.** These images are replaced by the `lint` tags of the [ansible image](https://github.com/its-me/image.ansible), which follow the same ansible-lint releases on top of the project's ansible-core image. Please switch to them:
>
> | Here | Use instead |
> |------|-------------|
> | `latest` | [`1tsme/ansible:lint`](https://hub.docker.com/r/1tsme/ansible) |
> | `<version>` (e.g. `26.11.1`) | `1tsme/ansible:lint-<version>` (e.g. `lint-26.11.1`) |

[ansible-lint](https://github.com/ansible/ansible-lint), the linter for Ansible playbooks, roles and collections, packaged as a multi-arch container image. Built on the official `python:alpine` image with `git` and `openssh-client` included, and rebuilt for every upstream release.

Source: [github.com/its-me/image.ansible-lint](https://github.com/its-me/image.ansible-lint)

## Usage

```
docker run --rm -v "$PWD:/work" -w /work 1tsme/ansible-lint:latest playbook.yml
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

## License

[MIT](https://github.com/its-me/image.ansible-lint/blob/main/LICENSE)
