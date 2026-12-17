ARG DEBEZIUM_DOCKER_REGISTRY_PRIMARY_NAME
FROM $DEBEZIUM_DOCKER_REGISTRY_PRIMARY_NAME/connect-base:3.8

LABEL maintainer="Debezium Community"

ENV DEBEZIUM_VERSION="3.8.0.Final" \
    MAVEN_REPO_CENTRAL="" \
    MAVEN_REPOS_ADDITIONAL="" \
    MONGODB_MD5=76b34d578e4e596bdb69f250c0c79cfd \
    MYSQL_MD5=1c9be9ee7b0ced55612ba0310de282e8 \
    MARIADB_MD5=b0bc0c62e2cbf688db8417840922a787 \
    POSTGRES_MD5=26d695bfbc49d683ceece6b82983845d \
    SQLSERVER_MD5=d349a6de20c60761a4bf06348183ad51 \
    ORACLE_MD5=88865fc235ba968c0515894be37835b7 \
    DB2_MD5=e8ea4b8e746c5f048e5ce1de7f3e9b02 \
    SPANNER_MD5=b52118f195d954065349f0d7dfbe9638 \
    VITESS_MD5=3786e4b096f7177d6f6986a08226c28f \
    JDBC_MD5=e20ad67e4b26b1f4375325197b7a12f3 \
    ELASTICSEARCH_MD5=052e106f8adc84f9bdf0cf3a629a287c \
    INFORMIX_MD5=94a5621530080413669443c71d15dd19 \
    IBMI_MD5=901ec4d9c6a827ff2eec6ed324b25c00 \
    COCKROACHDB_MD5=fa0cfcba22c9e5209267e1a6a9c42f37 \
    SCRIPTING_MD5=fff1978c8e6ea3a347a34e6b197ea691 \
    CHRONICLE_QUEUE_MD5=177b46d276a3b7207473a618a0398345

RUN docker-maven-download debezium mongodb "$DEBEZIUM_VERSION" "$MONGODB_MD5" && \
    docker-maven-download debezium mysql "$DEBEZIUM_VERSION" "$MYSQL_MD5" && \
    docker-maven-download debezium mariadb "$DEBEZIUM_VERSION" "$MARIADB_MD5" && \
    docker-maven-download debezium postgres "$DEBEZIUM_VERSION" "$POSTGRES_MD5" && \
    docker-maven-download debezium sqlserver "$DEBEZIUM_VERSION" "$SQLSERVER_MD5" && \
    docker-maven-download debezium oracle "$DEBEZIUM_VERSION" "$ORACLE_MD5" && \
    docker-maven-download debezium jdbc "$DEBEZIUM_VERSION" "$JDBC_MD5" && \
    docker-maven-download debezium-additional db2 db2 "$DEBEZIUM_VERSION" "$DB2_MD5" && \
    docker-maven-download debezium-additional spanner spanner "$DEBEZIUM_VERSION" "$SPANNER_MD5" && \
    docker-maven-download debezium-additional vitess vitess "$DEBEZIUM_VERSION" "$VITESS_MD5" && \
    docker-maven-download debezium-additional informix informix "$DEBEZIUM_VERSION" "$INFORMIX_MD5" && \
    docker-maven-download debezium-additional ibmi ibmi "$DEBEZIUM_VERSION" "$IBMI_MD5" && \
    docker-maven-download debezium-additional cockroachdb cockroachdb "$DEBEZIUM_VERSION" "$COCKROACHDB_MD5" && \
    docker-maven-download debezium-additional elasticsearch elasticsearch "$DEBEZIUM_VERSION" "$ELASTICSEARCH_MD5" && \
    docker-maven-download debezium-optional scripting "$DEBEZIUM_VERSION" "$SCRIPTING_MD5" && \
    docker-maven-download debezium-store storage-chronicle-queue "$DEBEZIUM_VERSION" "$CHRONICLE_QUEUE_MD5"

