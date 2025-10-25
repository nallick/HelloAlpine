# A Swift 6 "Hello World" app in an Alpine Linux container.

This shows how to build a statically-linked musl-compatible Swift executable for Linux.

Docker image sizes for base images with Swift 6.2:
```
swift:latest 3.82 GB
swift:slim 354 MB
alpine:latest 55.5 MB
alpine:latest (stripping debug symbols -> -Xlinker -S): 19.6 MB
alpine:latest (stripping everything -> -Xlinker -s): 15.5 MB
```

Usage:
```
docker build -t hello-alpine .
docker run hello-alpine
```
