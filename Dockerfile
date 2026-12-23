
FROM ubuntu:latest

WORKDIR /home
EXPOSE 4040 8080 8081 8082 8083 8084
ENV PATH="${PATH}:/root/.cargo/bin/"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        bash \
        vim \
        curl \
        wget \
        git \
        fzf \
        gnupg \
        jq \
        libxml2-utils \
        gcc \
        libc-dev \
        binutils \
        make \
        gdb \
#cppcheck <file>|<path>
        cppcheck \
#indent -kr|-linux <file>
        indent \
        rustup

RUN rustup update
RUN rustup default stable
RUN cargo install rustlings

ENTRYPOINT ["/bin/bash"]
