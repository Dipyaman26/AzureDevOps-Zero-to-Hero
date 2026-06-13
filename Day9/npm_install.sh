#!/bin/bash
set -euo pipefail

sudo apt-get update || { echo "ERROR: apt-get update failed"; exit 1; }
sudo apt-get install -y npm || { echo "ERROR: Failed to install npm"; exit 1; }
