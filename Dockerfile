# Stable Alpine Linux release
FROM alpine:3.24

LABEL org.opencontainers.image.authors="Netstack GmbH"
LABEL org.opencontainers.image.description="Alpine Linux with OpenJRE 17, Bash and Git"

# Install Java 17 JRE and utilities
RUN apk upgrade --no-cache && \
    apk add --no-cache \
    openjdk17-jre \
    bash \
    git \
    openssh-client \
    ca-certificates \
    && update-ca-certificates

# Verify Java installation during build
RUN java -version && javac -version

CMD ["/bin/bash"]
