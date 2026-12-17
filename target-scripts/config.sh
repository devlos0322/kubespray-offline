#!/bin/bash
# Kubespray version to download.
#   - Release version (e.g. "2.32.0")
#   - Branch name ("master" or "release-x.y")
#   - Git commit hash (7-40 hex chars), checked out by get-kubespray.sh
#
# Kubernetes 1.37 is not supported by any Kubespray release yet (2.32.x supports
# up to 1.36), so this pins a master commit whose default kube_version is 1.37.4.
# Pinning a commit (instead of "master") keeps the downloaded artifacts reproducible.
#   kubernetes-sigs/kubespray master @ 2026-12-16
#   kube_version 1.37.4 / etcd 3.7.4 / calico 3.33.1 / ansible 14 (ansible-core 2.21)
KUBESPRAY_VERSION=${KUBESPRAY_VERSION:-aa1a17a68932b4cbdae65d2e94ca5e4efe99e5ad}
#KUBESPRAY_VERSION=${KUBESPRAY_VERSION:-2.32.0}
#KUBESPRAY_VERSION=${KUBESPRAY_VERSION:-master}

# Versions of containerd related binaries used in `install-containerd.sh`
# These version must be same as kubespray.
# Refer `roles/kubespray_defaults/vars/main/checksums.yml` of kubespray.
RUNC_VERSION=1.5.3
CONTAINERD_VERSION=2.3.8
NERDCTL_VERSION=2.4.3
CNI_VERSION=1.10.0

# Some container versions, must be same as ../imagelists/images.txt
NGINX_VERSION=1.31.6
REGISTRY_VERSION=3.1.1

# nginx http port
NGINX_PORT=${NGINX_PORT:-80}

# container registry port
REGISTRY_PORT=${REGISTRY_PORT:-35000}

# Additional container registry hosts
#ADDITIONAL_CONTAINER_REGISTRY_LIST=${ADDITIONAL_CONTAINER_REGISTRY_LIST:-"myregistry.io"}
ADDITIONAL_CONTAINER_REGISTRY_LIST=${ADDITIONAL_CONTAINER_REGISTRY_LIST:-""}

# Architecture of binary files
# Detect OS type and get architecture accordingly
map_arch() {
    case "$1" in
        x86_64)
            echo "amd64"
            ;;
        aarch64)
            echo "arm64"
            ;;
        *)
            echo "$1"
            ;;
    esac
}

if [ -e /etc/redhat-release ]; then
    # RHEL/AlmaLinux/Rocky Linux
    ARCH=$(uname -m)
    IMAGE_ARCH=$(map_arch "$ARCH")
elif command -v dpkg >/dev/null 2>&1; then
    # Ubuntu/Debian
    IMAGE_ARCH=$(dpkg --print-architecture)
else
    # Fallback: use uname -m
    ARCH=$(uname -m)
    IMAGE_ARCH=$(map_arch "$ARCH")
fi
