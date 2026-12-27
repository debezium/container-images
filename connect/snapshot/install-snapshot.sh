#!/bin/bash

#
# Download Debezium snapshot artifacts from $MAVEN_OSS_SNAPSHOT and install them.
# The version is read from /tmp/debezium_version.txt.
#
# - install-snapshot plugin NAME...   # debezium-connector-NAME plugin archive, extracted into $KAFKA_CONNECT_PLUGINS_DIR
# - install-snapshot optional NAME... # debezium-NAME archive, extracted into $EXTERNAL_LIBS_DIR
# - install-snapshot jar NAME...      # debezium-NAME jar, stored in $KAFKA_CONNECT_PLUGINS_DIR/debezium-NAME
#
# Every download is retried. Any failure ends the script with a non-zero exit so that
# the image build fails instead of publishing an image without the artifact.
#
set -euo pipefail

DEBEZIUM_VERSION=$(cat /tmp/debezium_version.txt)
CURL="curl --silent --show-error --fail --location --retry 5 --retry-delay 5 --retry-all-errors"

fail() {
    echo "ERROR: $*" >&2
    exit 1
}

# Downloads ARTIFACT-<snapshot version>SUFFIX to OUTPUT, looking up the snapshot version
# of the EXTENSION file in maven-metadata.xml
download() {
    local ARTIFACT="$1"
    local EXTENSION="$2"
    local SUFFIX="$3"
    local OUTPUT="$4"
    local URL="$MAVEN_OSS_SNAPSHOT/io/debezium/$ARTIFACT/$DEBEZIUM_VERSION"

    $CURL -o /tmp/maven-metadata.xml "$URL/maven-metadata.xml" || \
        fail "Failed to download maven-metadata.xml for $ARTIFACT $DEBEZIUM_VERSION"
    SNAPSHOT_VERSION=$(awk -F'<[^>]+>' "/<extension>$EXTENSION<\\/extension>/ {getline; print \$2; exit}" /tmp/maven-metadata.xml)
    rm -f /tmp/maven-metadata.xml
    [ -n "$SNAPSHOT_VERSION" ] || fail "No snapshot version found for $ARTIFACT $DEBEZIUM_VERSION"

    local FILE="$ARTIFACT-$SNAPSHOT_VERSION$SUFFIX"
    echo "Downloading and installing $FILE ..."
    $CURL -o "$OUTPUT" "$URL/$FILE" || fail "Failed to download $FILE"
}

# Downloads an archive and extracts it into DIRECTORY
install_archive() {
    local ARTIFACT="$1"
    local SUFFIX="$2"
    local DIRECTORY="$3"

    download "$ARTIFACT" tar.gz "$SUFFIX" /tmp/package.tar.gz
    tar -xzf /tmp/package.tar.gz -C "$DIRECTORY" || fail "Failed to extract $ARTIFACT-$SNAPSHOT_VERSION$SUFFIX"
    rm -f /tmp/package.tar.gz
    echo "Successfully installed $ARTIFACT-$SNAPSHOT_VERSION!"
}

install_jar() {
    local ARTIFACT="$1"
    local DIRECTORY="$KAFKA_CONNECT_PLUGINS_DIR/$ARTIFACT"

    mkdir -p "$DIRECTORY"
    download "$ARTIFACT" jar .jar "$DIRECTORY/$ARTIFACT.jar"
    echo "Successfully installed $ARTIFACT-$SNAPSHOT_VERSION!"
}

MODE="${1:-}"
[ $# -ge 2 ] || fail "Usage: install-snapshot plugin|optional|jar NAME..."
shift

for NAME in "$@"; do
    case "$MODE" in
        plugin )   install_archive "debezium-connector-$NAME" -plugin.tar.gz "$KAFKA_CONNECT_PLUGINS_DIR" ;;
        optional ) install_archive "debezium-$NAME" .tar.gz "$EXTERNAL_LIBS_DIR" ;;
        jar )      install_jar "debezium-$NAME" ;;
        * )        fail "Unknown mode '$MODE', expected plugin, optional or jar" ;;
    esac
done
