FROM ubuntu:26.04

ARG TARGETARCH

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    dnsutils \
    iproute2 \
    iputils-ping \
    jq \
    net-tools \
    netcat-openbsd \
    nmap \
    openssl \
    openssh-client \
    socat \
    tcpdump \
    traceroute \
    wget \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

RUN KUBECTL_VERSION=$(curl -fsSL https://dl.k8s.io/release/stable.txt) \
  && curl -fsSL "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${TARGETARCH}/kubectl" \
     -o /usr/local/bin/kubectl \
  && chmod +x /usr/local/bin/kubectl

RUN HELM_VERSION=$(curl -fsSL https://api.github.com/repos/helm/helm/releases/latest | jq -r .tag_name) \
  && curl -fsSL "https://get.helm.sh/helm-${HELM_VERSION}-linux-${TARGETARCH}.tar.gz" \
     | tar -xz --strip-components=1 -C /usr/local/bin "linux-${TARGETARCH}/helm"

RUN ETCD_VERSION=$(curl -fsSL https://api.github.com/repos/etcd-io/etcd/releases/latest | jq -r .tag_name) \
  && curl -fsSL "https://github.com/etcd-io/etcd/releases/download/${ETCD_VERSION}/etcd-${ETCD_VERSION}-linux-${TARGETARCH}.tar.gz" \
     | tar -xz --strip-components=1 -C /usr/local/bin \
         "etcd-${ETCD_VERSION}-linux-${TARGETARCH}/etcdctl" \
         "etcd-${ETCD_VERSION}-linux-${TARGETARCH}/etcdutl"

CMD ["/bin/bash"]
