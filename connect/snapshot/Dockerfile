FROM quay.io/debezium/connect-base:3.9

LABEL maintainer="Debezium Community"

# DEBEZIUM_VERSION is optional. If not provided, it will be auto-detected
# from the debezium/debezium GitHub repository's main branch pom.xml.
# To use a specific version: docker build --build-arg DEBEZIUM_VERSION=3.9.0-SNAPSHOT
ARG DEBEZIUM_VERSION=""

ENV MAVEN_OSS_SNAPSHOT="https://central.sonatype.com/repository/maven-snapshots"

#
# Auto-detect version from GitHub if not provided
#
RUN if [ -z "$DEBEZIUM_VERSION" ]; then \
        echo "DEBEZIUM_VERSION not provided, auto-detecting from GitHub..." && \
        DEBEZIUM_VERSION=$(curl -fsSL https://raw.githubusercontent.com/debezium/debezium/main/pom.xml | \
            grep -oP '<version>\K[^<]*-SNAPSHOT(?=</version>)' | \
            head -1) && \
        if [ -z "$DEBEZIUM_VERSION" ]; then \
            echo "ERROR: Failed to detect DEBEZIUM_VERSION from GitHub" && \
            exit 1; \
        fi && \
        echo "Detected version: $DEBEZIUM_VERSION"; \
    else \
        echo "Using provided DEBEZIUM_VERSION: $DEBEZIUM_VERSION"; \
    fi && \
    echo "$DEBEZIUM_VERSION" > /tmp/debezium_version.txt

COPY install-snapshot.sh /usr/local/bin/install-snapshot

#
# Download the snapshot version of the connectors and then install them into the `$KAFKA_CONNECT_PLUGINS_DIR/debezium` directory...
# Downloads are retried, and any failure ends the build so that no image is published with a missing artifact.
#
RUN install-snapshot plugin mysql mongodb postgres sqlserver oracle db2 jdbc elasticsearch spanner vitess informix ibmi mariadb cockroachdb

RUN install-snapshot optional scripting

RUN install-snapshot jar interceptor
