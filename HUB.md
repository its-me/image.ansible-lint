<!-- Linter for Ansible playbooks, roles and collections -->

# ansible-lint

[ansible-lint](https://github.com/ansible/ansible-lint) packaged as a multi-arch Docker image, built on the official `python:alpine` image with `git` and `openssh-client` included.

Source: [github.com/its-me/image.ansible-lint](https://github.com/its-me/image.ansible-lint)

## Usage

```
docker run --rm -v "$PWD:/work" -w /work ghcr.io/its-me/ansible-lint playbook.yml
```

## Tags

| Tag | Description |
|---|---|
| `latest` | Latest ansible-lint release |
| `X.Y.Z` | Specific ansible-lint version |

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

- [GitHub Container Registry](https://ghcr.io/its-me/ansible-lint)
- [Docker Hub](https://hub.docker.com/r/1tsme/ansible-lint)
- [Quay.io](https://quay.io/repository/itsme/ansible-lint)

## License

[MIT](https://github.com/its-me/image.ansible-lint/blob/main/LICENSE)
