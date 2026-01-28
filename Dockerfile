# Basic Dockerfile
# Project: https://roadmap.sh/projects/basic-dockerfile

# Use Alpine Linux as base image (lightweight ~5MB)
FROM alpine:latest

# Print "Hello, Captain!" when container runs
CMD ["echo", "Hello, Captain!"]
