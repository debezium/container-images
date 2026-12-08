ARG DEBEZIUM_DOCKER_REGISTRY_PRIMARY_NAME
FROM $DEBEZIUM_DOCKER_REGISTRY_PRIMARY_NAME/connect-base:3.8

LABEL maintainer="Debezium Community"

ENV DEBEZIUM_VERSION="3.8.0.Beta1" \
    MAVEN_REPO_CENTRAL="" \
    MAVEN_REPOS_ADDITIONAL="" \
    MONGODB_MD5=81dae0a03dc3bf5373e3664bc6330284 \
    MYSQL_MD5=0b6bd78b404c3c214f57607333a1df2c \
    MARIADB_MD5=3a201a616b754384dc0aa06ead59b0dd \
    POSTGRES_MD5=8f6678ed436bdc64f38c0354e7e6593a \
    SQLSERVER_MD5=eaf695ececc2540d32830e83dedda353 \
    ORACLE_MD5=33c6f3ac68591eacb4cbecf2159839ef \
    DB2_MD5=aeb8f045c9eb219cbef0d52672d737fa \
    SPANNER_MD5=88a28bfbfe99b79e475d35406c2bb254 \
    VITESS_MD5=5a9c27ec586682eb8156bf0c64803a93 \
    JDBC_MD5=c72457e6ce36c2c39c6b5e58b4c34080 \
    ELASTICSEARCH_MD5=6a0b7d72ffcfb8dbd444f0816a15dd29 \
    INFORMIX_MD5=73684798afa1d6d8ad9322be4c64e6ad \
    IBMI_MD5=51e7363ca678902bc731f58064b942f8 \
    COCKROACHDB_MD5=0dd9b55e03934c4db6866987c711d0d9 \
    SCRIPTING_MD5=4feba8ce9a457869171e8211f7abd213 \
    CHRONICLE_QUEUE_MD5=3873c64fc18780b9070fc4bc1d997632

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

