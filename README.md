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

## GitHub Actions

See the [GitHub Actions wiki page](https://github.com/tlhakhan/netdiag/wiki/GitHub-Actions) for workflow details and setup instructions.
