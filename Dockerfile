# https://github.com/harness/delegate-dockerfile/blob/main/Dockerfile
FROM redhat/ubi9-minimal:9.7

# https://developer.harness.io/docs/continuous-integration/use-ci/set-up-build-infrastructure/define-a-docker-build-infrastructure/#install-the-harness-docker-runner
ARG RUNNER_VERSION=0.1.25
ARG TARGETOS
ARG TARGETARCH
RUN curl -L -o /usr/local/bin/drone-docker-runner https://github.com/harness/harness-docker-runner/releases/download/v${RUNNER_VERSION}/drone-docker-runner-${TARGETOS}-${TARGETARCH} \
  && chmod +x /usr/local/bin/drone-docker-runner

HEALTHCHECK --interval=10s --timeout=1s --start-period=10s --retries=3 CMD drone-docker-runner client
CMD ["drone-docker-runner", "server"]
