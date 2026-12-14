ARG DEBEZIUM_DOCKER_REGISTRY_PRIMARY_NAME
FROM $DEBEZIUM_DOCKER_REGISTRY_PRIMARY_NAME/connect-base:3.8

LABEL maintainer="Debezium Community"

ENV DEBEZIUM_VERSION="3.8.0.CR1" \
    MAVEN_REPO_CENTRAL="" \
    MAVEN_REPOS_ADDITIONAL="" \
    MONGODB_MD5=64177a385f69343db29472d939335cf0 \
    MYSQL_MD5=73fdd370a3a1ba8f5e30e6c37efb8987 \
    MARIADB_MD5=66e4c3c518fa7ab9cfe0d4b4449dcd54 \
    POSTGRES_MD5=5c5560c7ff2616726bbcc5e5c062096d \
    SQLSERVER_MD5=5013a593ebfb96b2167ee8d10b4fbada \
    ORACLE_MD5=6627f259c7dfdd528c44cfa862d9aefc \
    DB2_MD5=a13e8fbff429cf38d79b1351ccd85047 \
    SPANNER_MD5=ff346946415535da4ff31c90d29248f5 \
    VITESS_MD5=c10aed3068c7344aaa2f5b885d35c556 \
    JDBC_MD5=d310588f2b04e20d398ae3c97897f923 \
    ELASTICSEARCH_MD5=630f5a2ef65a8554476ead1aacd9f8c7 \
    INFORMIX_MD5=f7553de2b4de3ce722a2c6fbbf43eaee \
    IBMI_MD5=63d2c36c8be685c937ff4ecca3238093 \
    COCKROACHDB_MD5=90d9056371fe9b987d313c23e244c6d4 \
    SCRIPTING_MD5=00706320af6e5304c0ee5de011d974fc \
    CHRONICLE_QUEUE_MD5=f9f810cf0251ce920dbbc42b594311e9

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

