#!/usr/bin/env bash
set -e
WARN=~/setup-warnings.txt
rm -f "$WARN"

# 1. Bioinformatics tools and R from apt.
# Each package is installed separately, so one missing package does not stop the setup.
sudo apt-get update
APT_PKGS="python3-venv samtools bcftools tabix bedtools plink1.9 plink2 r-base r-cran-data.table r-cran-ggplot2"
for p in $APT_PKGS; do
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "$p" \
    || echo "apt: could not install $p" >> "$WARN"
done

# PLINK 1.9 is installed as "plink1.9". Make "plink" point to it.
if [ -x /usr/bin/plink1.9 ]; then sudo ln -sf /usr/bin/plink1.9 /usr/local/bin/plink; fi

# 2. R package from CRAN
sudo Rscript -e 'install.packages("qqman", repos = "https://cloud.r-project.org")' \
  || echo "R: could not install qqman" >> "$WARN"

# 3. Python packages in a virtual environment (on PATH, see devcontainer.json)
python3 -m venv ~/.venv
~/.venv/bin/pip install --upgrade pip
~/.venv/bin/pip install numpy scipy pandas statsmodels scikit-learn matplotlib seaborn jupyterlab

# 4. Coding agents (CLI)
npm install -g @anthropic-ai/claude-code opencode-ai \
  || echo "npm: could not install coding agents" >> "$WARN"

if [ -f "$WARN" ]; then
  echo "Setup finished with warnings:"; cat "$WARN"
else
  echo "Setup finished without warnings."
fi
