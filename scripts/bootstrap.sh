#!/bin/bash
set -euo pipefail
apt-get update
apt-get install -y docker.io git
systemctl enable --now docker
snap install aws-cli --classic
