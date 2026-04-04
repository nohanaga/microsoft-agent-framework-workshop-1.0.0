#!/usr/bin/env bash
set -euo pipefail

echo "=== Microsoft Agent Framework Workshop - Manual Setup ==="

# Remove problematic apt source (Codespaces sometimes ships a broken yarn list)
sudo rm -f /etc/apt/sources.list.d/yarn.list

# Install system packages
echo "[1/3] Installing system packages (graphviz)..."
sudo apt update && sudo apt install -y graphviz

# Upgrade pip
echo "[2/3] Upgrading pip..."
pip install --upgrade pip

# Install Python dependencies
echo "[3/3] Installing Python dependencies..."
pip install -r requirements.txt

echo "=== Setup complete ==="
