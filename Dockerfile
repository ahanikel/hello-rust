FROM rust:1.76 as builder
RUN rustup target add `uname -m`-unknown-linux-musl
WORKDIR /usr/src/hello-rust
COPY . .
RUN cargo install --target $(uname -m)-unknown-linux-musl --path .

FROM alpine:3.23.3
COPY --from=builder /usr/local/cargo/bin/hello-rust /usr/local/bin/hello-rust
CMD ["hello-rust"]
