# Reuse Phix 1.0.5a installation while the upstream TLS certificate is expired.
FROM exercism/phix-test-runner@sha256:6db7558844075c7a0dc3c657b81702a5bd501702ee8e0a07b8a5a17fcac95922 AS phix

FROM ubuntu:26.04@sha256:f3d28607ddd78734bb7f71f117f3c6706c666b8b76cbff7c9ff6e5718d46ff64

COPY --from=phix /usr/local/phix /usr/local/phix
COPY --from=phix /usr/local/bin/builtins /usr/local/bin/builtins
COPY --from=phix /usr/local/bin/p /usr/local/bin/p

RUN p --version

WORKDIR /opt/test-runner
COPY . .
ENTRYPOINT ["/opt/test-runner/bin/run.sh"]
