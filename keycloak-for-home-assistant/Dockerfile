# renovate: datasource=github-releases depName=keycloak/keycloak packageName=keycloak/keycloak versioning=semver
ARG KEYCLOAK_VERSION=26.8.4

# The result is the same for every architecture, so build it only once
FROM --platform=$BUILDPLATFORM ghcr.io/home-assistant/base:3.24 AS builder
ARG KEYCLOAK_VERSION

RUN apk add --no-cache openjdk21-jre-headless curl unzip

RUN curl -fsSL https://github.com/keycloak/keycloak/releases/download/${KEYCLOAK_VERSION}/keycloak-${KEYCLOAK_VERSION}.zip -o /keycloak.zip \
    && unzip -q /keycloak.zip -d /opt \
    && mv /opt/keycloak-${KEYCLOAK_VERSION} /opt/keycloak \
    && /opt/keycloak/bin/kc.sh build --db=mariadb

FROM ghcr.io/home-assistant/base:3.24

RUN apk add --no-cache openjdk21-jre-headless

COPY --from=builder /opt/keycloak /opt/keycloak

COPY run.sh /etc/services.d/keycloak/run
RUN chmod a+x /etc/services.d/keycloak/run
