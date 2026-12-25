# Builds drr for Linux. An old Debian, so that the program also runs on
# systems with an old glibc.
FROM rust:1.98-bullseye
RUN dpkg --add-architecture amd64 && apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends git gcc-x86-64-linux-gnu g++-x86-64-linux-gnu libc6-dev-amd64-cross \
 && rm -rf /var/lib/apt/lists/*
RUN rustup target add x86_64-unknown-linux-gnu aarch64-unknown-linux-gnu
ENV CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=x86_64-linux-gnu-gcc \
    CARGO_TARGET_DIR=/target
WORKDIR /src
