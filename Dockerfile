FROM debian:trixie-slim AS builder
LABEL author="X Author Name"

RUN apt-get update && \
    apt-get install -y --no-install-recommends build-essential ca-certificates cmake git && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy source code
COPY . .

# Build the project
RUN cmake --preset release && cmake --build --preset release

# Runtime stage (glibc + libstdc++ compatible with debian:trixie)
FROM gcr.io/distroless/cc-debian13:nonroot

COPY --from=builder /app/build/bin/example-cxx-cmake /example-cxx-cmake

USER nonroot:nonroot

CMD ["/example-cxx-cmake"]
