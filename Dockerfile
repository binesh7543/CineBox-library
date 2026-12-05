FROM rust:1.83-slim AS builder
WORKDIR /app

COPY Cargo.toml ./
COPY src ./src

RUN cargo build --release

FROM debian:bookworm-slim
WORKDIR /app

COPY --from=builder /app/target/release/cinebox-library /app/cinebox-library

CMD ["/app/cinebox-library"]
