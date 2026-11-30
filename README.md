# AI coding agent workshop: setup guide

In this workshop, each participant works on their own cloud Linux machine with **GitHub Codespaces**. You do not need to install Python, R, conda or bioinformatics tools on your laptop. You only need a GitHub account and a web browser.

Your machine comes with:

- A conda environment named `workshop`, ready to use without activation, with Python 3.12, R, samtools, bcftools, htslib (tabix, bgzip), bedtools, PLINK 1.9, PLINK 2, GCTA and REGENIE
- Python packages: numpy, scipy, pandas, statsmodels, scikit-learn, matplotlib, seaborn, JupyterLab
- R packages: data.table, ggplot2, qqman
- Coding agents for the terminal: Claude Code and OpenCode

Please complete steps 1 to 4 **before the workshop**. The first build takes 5 to 10 minutes.

---

## Before you start

- A **personal** GitHub account. Create one at [github.com](https://github.com/) if you do not have one.
- A web browser (Chrome, Edge or Firefox).

**About cost:** GitHub gives every personal account a free monthly quota for Codespaces. On the 2-core machine that we use, this is about **60 hours per month**. If you use all of the quota and have no payment method on your account, GitHub stops your codespace. It does not charge you.

---

## Step 1: Create your own repository from the template

1. Go to **https://github.com/datngu/workshop-template**.
2. Click **Use this template** → **Create a new repository**.
3. Enter a repository name, for example `workshop-<your-name>`. You can make it public or private.
4. Click **Create repository**.

![Use this template](docs/images/01-use-this-template.png)

Do **not** select **Open in a codespace**. If you use that option, your work is not saved to a repository, and you can lose it.

---

## Step 2: Create your codespace

1. In **your new repository**, click the green **Code** button.
2. Select the **Codespaces** tab.
3. Click **Create codespace on main**.

![Create codespace](docs/images/02-create-codespace.png)

A new browser tab opens with VS Code. The first build installs all tools and takes 5 to 10 minutes. To see the progress, click **View logs**.

---

## Step 3: Trust the folder

When VS Code asks *"Do you trust the authors of the files in this folder?"*, click **Trust Folder & Continue**.

![Trust folder](docs/images/03-trust-folder.png)

---

## Step 4: Check your environment

When the build is complete, click the **+** icon in the terminal panel to open a new terminal. Then run:

```sh
which python
python --version
samtools --version | head -1
bcftools --version | head -1
plink --version
plink2 --version
claude --version
opencode --version
```

The first command must print `/opt/conda/envs/workshop/bin/python`. Each other command must print a version number. You do not need to run `conda activate`, because all tools are already on your `PATH`. If one command fails, see [Troubleshooting](#troubleshooting).

**Your setup is now complete.**

---

## Working in your codespace

Your codespace is a normal Linux machine. You can:

- Run code in the terminal, for example `python script.py`, `Rscript analysis.R` or `plink ...`.
- Open images, PDFs and Jupyter notebooks (`.ipynb`) in the Explorer panel on the left.
- Install more packages with `conda install` or `pip install`.

**Save your work to GitHub** often:

```sh
git add .
git commit -m "Describe your change"
git push
```

Git is already connected to your GitHub account. You do not need to set up SSH keys or tokens.

**Important:**

- Keep your code and data in `/workspaces/<your-repo-name>`. Files outside this folder can be lost if the codespace is rebuilt.
- Use **public or synthetic data only**. Do not upload sensitive or personal data to Codespaces.
- **Never** write API keys or passwords in your code or commit them to Git.

---

## Optional: use VS Code on your laptop

If you prefer VS Code on your laptop instead of the browser:

1. Install [VS Code](https://code.visualstudio.com/) and the **GitHub Codespaces** extension.
2. Press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) and select **Codespaces: Connect to Codespace**.
3. Sign in to GitHub and select your codespace.

The code still runs in the cloud. Only the editor runs on your laptop.

---

## Stop your codespace when you finish

A running codespace uses your free quota. **Closing the browser tab does not stop it immediately.** It continues to run for up to 30 minutes.

To stop it, use one of these methods:

- In VS Code, press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) and select **Codespaces: Stop Current Codespace**.
- Go to **https://github.com/codespaces**, click **⋯** next to your codespace, and select **Stop codespace**.

![Your codespaces](docs/images/04-your-codespaces.png)

When you stop a codespace, your files and the conda environment stay. The next start is fast.

To restart, go to **https://github.com/codespaces** and click your codespace.

**Tip:** Set a shorter idle timeout (for example 15 minutes) at **https://github.com/settings/codespaces** → **Default idle timeout**.

---

## Troubleshooting

**A tool shows `command not found`**
The setup can still be running. Wait until the build is complete, then open a new terminal (click **+** in the terminal panel). To see the progress, press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) and select **Codespaces: View Creation Log**.

**The codespace build failed**
Press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) and select **Codespaces: View Creation Log**. Send a screenshot of the error to the workshop organizers.

**An analysis is too slow or runs out of memory**
Press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`), select **Codespaces: Change Machine Type**, and select the 4-core machine. This uses your quota twice as fast, so change back when you finish.

**GitHub says that you have used all of your quota**
Contact the workshop organizers.
