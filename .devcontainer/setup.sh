#!/usr/bin/env bash
set -e

# Create the conda environment.
# Its bin folder is on PATH (see devcontainer.json), so no activation is needed.
conda config --set channel_priority strict
conda env create -f environment.yml
conda init bash

# Install coding agents (CLI)
npm install -g @anthropic-ai/claude-code opencode-ai
