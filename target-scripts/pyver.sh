#!/bin/bash
# Select python version
#
# Ansible 14 (ansible-core 2.21), required by Kubespray for Kubernetes 1.37,
# supports Python 3.12 - 3.14 on the control node.

. /etc/os-release

# Python version
PY=3.12

if [ -e /etc/redhat-release ]; then
    case "$VERSION_ID" in
        7*)
            # RHEL/CentOS 7
            echo "FATAL: RHEL/CentOS 7 is not supported anymore."
            exit 1
            ;;
        8*|9*)
            # python3.12 is provided by AppStream (RHEL 8.10+ / 9.4+)
            ;;
        10*)
            ;;
        *)
            echo "Unknown version_id: $VERSION_ID"
            exit 1
            ;;
    esac
else
    case "$VERSION_ID" in
        20.04|22.04)
            # python3.12 is not in the official repo: provided by deadsnakes PPA
            ;;
        24.04)
            ;;
        26.04)
            PY=3.14
            ;;
    esac
fi
