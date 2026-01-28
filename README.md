# Basic Dockerfile

Belajar dasar-dasar Docker dengan membuat Dockerfile sederhana yang mencetak "Hello, Captain!" ke console.

Project reference: [roadmap.sh/projects/basic-dockerfile](https://roadmap.sh/projects/basic-dockerfile)

---

## Project Structure

```
basic-dockerfile/
├── Dockerfile           # Basic version
├── Dockerfile.advanced  # With name argument (stretch goal)
└── README.md
```

---

## Quick Start

### Prerequisites

Pastikan Docker sudah terinstall:

```bash
docker --version
# Docker version 24.0.x, build xxxxx
```

Jika belum, install Docker:
```bash
# Ubuntu
sudo apt update
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker

# Tambahkan user ke docker group (optional, supaya tidak perlu sudo)
sudo usermod -aG docker $USER
# Logout dan login kembali
```

---

## Basic Version

### Build Image

```bash
# Masuk ke folder project
cd basic-dockerfile

# Build docker image
docker build -t hello-docker .
```

Output:
```
[+] Building 2.1s (5/5) FINISHED
 => [internal] load build definition from Dockerfile
 => [internal] load .dockerignore
 => [internal] load metadata for docker.io/library/alpine:latest
 => [1/1] FROM docker.io/library/alpine:latest
 => exporting to image
 => => naming to docker.io/library/hello-docker
```

### Run Container

```bash
docker run hello-docker
```

Output:
```
Hello, Captain!
```

---

## Advanced Version (Stretch Goal)

Versi advanced memungkinkan passing nama sebagai argument.

### Build Image

```bash
docker build -t hello-docker-advanced -f Dockerfile.advanced .
```

### Run dengan Default Name

```bash
docker run hello-docker-advanced
```

Output:
```
Hello, Captain!
```

### Run dengan Custom Name

```bash
docker run -e NAME="Amir" hello-docker-advanced
```

Output:
```
Hello, Amir!
```

---

## Dockerfile Explained

### Basic Version

```dockerfile
# Use Alpine Linux as base image (lightweight ~5MB)
FROM alpine:latest

# Print "Hello, Captain!" when container runs
CMD ["echo", "Hello, Captain!"]
```

| Instruction | Description |
|-------------|-------------|
| `FROM` | Base image yang digunakan |
| `CMD` | Command yang dijalankan saat container start |

### Advanced Version

```dockerfile
# Use Alpine Linux as base image
FROM alpine:latest

# Default name if not provided
ENV NAME="Captain"

# Print greeting with the name
CMD echo "Hello, ${NAME}!"
```

| Instruction | Description |
|-------------|-------------|
| `FROM` | Base image yang digunakan |
| `ENV` | Set environment variable dengan default value |
| `CMD` | Command dengan variable substitution |

---

## Docker Commands Cheat Sheet

### Image Commands

```bash
# List images
docker images

# Build image
docker build -t <name>:<tag> .

# Remove image
docker rmi <image-name>

# Remove unused images
docker image prune
```

### Container Commands

```bash
# Run container
docker run <image-name>

# Run with custom name
docker run --name my-container <image-name>

# Run interactively
docker run -it <image-name> /bin/sh

# Run with environment variable
docker run -e VAR=value <image-name>

# List running containers
docker ps

# List all containers
docker ps -a

# Remove container
docker rm <container-id>

# Remove all stopped containers
docker container prune
```

---

## Why Alpine?

Alpine Linux dipilih sebagai base image karena:

| Feature | Alpine | Ubuntu |
|---------|--------|--------|
| Size | ~5 MB | ~77 MB |
| Security | Minimal attack surface | More packages = more vulnerabilities |
| Speed | Fast download & build | Slower |

Untuk production, Alpine sangat populer karena ukurannya yang kecil.

---

## Verify Image Size

```bash
docker images hello-docker
```

Output:
```
REPOSITORY     TAG       IMAGE ID       CREATED          SIZE
hello-docker   latest    abc123def456   10 seconds ago   7.38MB
```

---

## Alternative CMD Formats

```dockerfile
# Exec form (recommended) - runs directly
CMD ["echo", "Hello, Captain!"]

# Shell form - runs via /bin/sh -c
CMD echo "Hello, Captain!"
```

**Exec form** lebih direkomendasikan karena:
- Tidak ada shell processing overhead
- Signal handling lebih baik
- Lebih predictable

---

## Troubleshooting

### Permission Denied

```bash
# Jalankan dengan sudo
sudo docker build -t hello-docker .

# Atau tambahkan user ke docker group
sudo usermod -aG docker $USER
# Logout dan login kembali
```

### Image Not Found

```bash
# Pastikan sudah build
docker images | grep hello-docker

# Build ulang jika tidak ada
docker build -t hello-docker .
```

### Cannot Connect to Docker Daemon

```bash
# Start docker service
sudo systemctl start docker

# Check status
sudo systemctl status docker
```

---

## What I Learned

1. **Dockerfile basics** - FROM, CMD instructions
2. **Docker build** - Creating images from Dockerfile
3. **Docker run** - Running containers from images
4. **Environment variables** - Passing configuration to containers
5. **Alpine Linux** - Lightweight base image for containers

---

## Next Steps

Setelah project ini, bisa lanjut ke:

- **Multi-stage builds** - Optimize image size
- **Docker Compose** - Multiple containers
- **Docker networking** - Container communication
- **Docker volumes** - Persistent data

---

## References

- [Docker Documentation](https://docs.docker.com/)
- [Dockerfile Reference](https://docs.docker.com/engine/reference/builder/)
- [Alpine Linux](https://alpinelinux.org/)
- [Docker Hub](https://hub.docker.com/)

---

*Project completed as part of DevOps learning journey*
