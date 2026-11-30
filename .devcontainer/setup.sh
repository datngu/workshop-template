#!/usr/bin/env bash
set -e

# Create the conda environment
conda config --set channel_priority strict
conda env create -f environment.yml
conda init bash
echo "conda activate workshop" >> ~/.bashrc

# Install coding agents (CLI)
npm install -g @anthropic-ai/claude-code opencode-ai
