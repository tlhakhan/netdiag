FROM ubuntu:26.04

ARG TARGETARCH

RUN apt-get update && apt-get install -y --no-install-recommends \
    apache2-utils \
    ca-certificates \
    curl \
    dnsutils \
    iperf3 \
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

RUN GRPCURL_VERSION=$(curl -fsSL https://api.github.com/repos/fullstorydev/grpcurl/releases/latest | jq -r .tag_name) \
  && GRPCURL_ARCH=$([ "${TARGETARCH}" = "amd64" ] && echo "x86_64" || echo "${TARGETARCH}") \
  && curl -fsSL "https://github.com/fullstorydev/grpcurl/releases/download/${GRPCURL_VERSION}/grpcurl_${GRPCURL_VERSION#v}_linux_${GRPCURL_ARCH}.tar.gz" \
     | tar -xz -C /usr/local/bin grpcurl

RUN FORTIO_VERSION=$(curl -fsSL https://api.github.com/repos/fortio/fortio/releases/latest | jq -r .tag_name) \
  && curl -fsSL "https://github.com/fortio/fortio/releases/download/${FORTIO_VERSION}/fortio-linux_${TARGETARCH}-${FORTIO_VERSION#v}.tgz" \
     | tar -xz -C /usr/local/bin --strip-components=2 "usr/bin/fortio"

WORKDIR /root

CMD ["sleep", "3600"]
