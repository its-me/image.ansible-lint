# ansible-lint

[ansible-lint](https://github.com/ansible/ansible-lint) packaged as a multi-arch Docker image, built on the official `python:alpine` image with `git` and `openssh-client` included.

## Usage

```
docker run --rm -v "$PWD:/work" -w /work ghcr.io/its-me/ansible-lint:latest playbook.yml
```

## Tags

| Tag | Description |
|---|---|
| `latest` | Latest ansible-lint release |
| `X.Y.Z` | Specific ansible-lint version |

## Platforms

`linux/amd64` · `linux/arm64`

## Registries

| Registry | Repository |
|---|---|
| GitHub Container Registry | [ghcr.io/its-me/ansible-lint](https://ghcr.io/its-me/ansible-lint) |
| Docker Hub | [hub.docker.com/r/1tsme/ansible-lint](https://hub.docker.com/r/1tsme/ansible-lint) |
| Quay.io | [quay.io/repository/itsme/ansible-lint](https://quay.io/repository/itsme/ansible-lint) |

## License

[MIT](LICENSE)
