#
# Dockerfile
#
# Copyright © 2025 Nick Nallick. Licensed under the MIT License.
#

# Use the official Swift Docker image as the base of the build stage
FROM swift:6.2 AS builder

# Install the static Linux Swift SDK (find the install command under "Swift SDK Bundles" at: https://www.swift.org/install/linux/)
RUN swift sdk install \
    https://download.swift.org/swift-6.2-release/static-sdk/swift-6.2-RELEASE/swift-6.2-RELEASE_static-linux-0.0.1.artifactbundle.tar.gz \
    --checksum d2225840e592389ca517bbf71652f7003dbf45ac35d1e57d98b9250368769378

# Create a builder directory inside the build stage container
WORKDIR /builder

# Copy the Swift project files into the container
COPY . .

# Build the application for static Linux (musl-compatible) and maximum linker stripping (-s)
RUN swift build --configuration release --arch aarch64 --swift-sdk aarch64-swift-linux-musl -Xlinker -s

# Use the latest alpine image for a smaller runtime container in the deployment stage
FROM alpine:latest

# Copy the built executable from the builder stage (here we're both building on and targeting aarch64)
COPY --from=builder /builder/.build/aarch64-swift-linux-musl/release/HelloAlpine /usr/local/bin/HelloAlpine

# Define the executable to run when the container starts
ENTRYPOINT ["/usr/local/bin/HelloAlpine"]
