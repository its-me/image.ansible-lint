FROM python:alpine

ARG ANSIBLE_LINT_VERSION
LABEL org.opencontainers.image.version=$ANSIBLE_LINT_VERSION
LABEL org.opencontainers.image.source=https://github.com/its-me/image.ansible-lint
LABEL org.opencontainers.image.title="ansible-lint"
LABEL org.opencontainers.image.description="Linter for Ansible playbooks, roles and collections"
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.authors="Sergey Kanafyev <sergeykanafyev@gmail.com>"

ENV PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore

RUN apk upgrade --no-cache \
 && apk add --no-cache git openssh-client

RUN pip install --no-cache-dir "ansible-lint==${ANSIBLE_LINT_VERSION}"

RUN ansible-lint --version

ENTRYPOINT ["ansible-lint"]
