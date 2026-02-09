FROM postgres:15-alpine

RUN apk add --no-cache \
    build-base \
    clang15 \
    llvm15 \
    git

RUN git clone --branch v0.5.1 https://github.com/pgvector/pgvector.git \
    && cd pgvector \
    && make \
    && make install
