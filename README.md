# netdiag

A Docker image based on Ubuntu 26.04 LTS with common network and Kubernetes diagnostic tools.

## Included Tools

### Network (apt)

| Tool | Package | Purpose |
|------|---------|---------|
| `ping` | iputils-ping | ICMP reachability |
| `ssh`, `scp` | openssh-client | Secure shell / file copy |
| `arp`, `ifconfig`, `netstat` | net-tools | ARP table, interface and socket stats |
| `tcpdump` | tcpdump | Packet capture |
| `curl` | curl | HTTP(S) client |
| `wget` | wget | HTTP(S) downloader |
| `nmap` | nmap | Port and network scanner |
| `nc` | netcat-openbsd | TCP/UDP relay and port testing |
| `traceroute` | traceroute | Hop-by-hop path tracing |
| `dig`, `nslookup` | dnsutils | DNS resolution |
| `ip`, `ss` | iproute2 | Network config and socket stats |
| `socat` | socat | Multipurpose socket relay |
| `openssl` | openssl | TLS/cert inspection |
| `jq` | jq | JSON parsing |

### Kubernetes (binaries, latest stable at build time)

| Tool | Purpose |
|------|---------|
| `kubectl` | Kubernetes CLI |
| `helm` | Kubernetes package manager |
| `etcdctl` | etcd client |
| `etcdutl` | etcd offline utility |

## Image Locations

```bash
# GHCR
docker pull ghcr.io/tlhakhan/netdiag:latest

# Docker Hub
docker pull tlhakhan/netdiag:latest
```

## Local Testing (docker-2.local)

SSH into the Docker host, then clone the repo and build:

```bash
ssh docker-2.local
git clone https://github.com/tlhakhan/netdiag.git
cd netdiag
docker build -t netdiag:test .
```

Run interactively:

```bash
docker run --rm -it netdiag:test bash
```

## GitHub Actions

The workflow in [.github/workflows/build-and-push.yml](.github/workflows/build-and-push.yml) builds a multi-arch image (`linux/amd64` + `linux/arm64`) and pushes to both GHCR and Docker Hub.

| Trigger | Result |
|---------|--------|
| Push to `main` | Pushes `:latest` |
| Push tag `v1.2.3` | Pushes `:1.2.3` and `:1.2` |
| Pull request | Build only, no push |

### Setting up Docker Hub secrets

1. Go to [Docker Hub](https://hub.docker.com) → Account Settings → Security → **New Access Token**
2. Set permissions to **Read & Write**, copy the token
3. In this GitHub repo go to **Settings → Secrets and variables → Actions** and add:
   - `DOCKERHUB_USERNAME` — your Docker Hub username
   - `DOCKERHUB_TOKEN` — the access token from step 2

GHCR requires no setup — the workflow uses the built-in `GITHUB_TOKEN`.
