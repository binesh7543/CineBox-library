# Stage 1: Build Rust binary
FROM rust:1.83-slim AS builder
WORKDIR /app

COPY Cargo.toml ./
COPY src ./src

RUN cargo build --release

# Stage 2: Minimal runtime image
FROM debian:bookworm-slim
WORKDIR /app

COPY --from=builder /app/target/release/cinebox-library /app/cinebox-library

CMD ["/app/cinebox-library"]
