# AI coding agent workshop: setup guide

In this workshop, each participant works on their own cloud Linux machine with **GitHub Codespaces**. You do not need to install Python, R or bioinformatics tools on your laptop. You only need a GitHub account and a web browser.

Your machine comes with:

- Bioinformatics tools: samtools, bcftools, tabix, bgzip, bedtools, PLINK 1.9 and PLINK 2
- R with the packages data.table, ggplot2 and qqman
- Python 3 with numpy, scipy, pandas, statsmodels, scikit-learn, matplotlib, seaborn and JupyterLab
- Coding agents for the terminal: Claude Code and OpenCode

All tools are ready to use. You do not need to activate an environment.

Please complete steps 1 to 5 **before the workshop**. The first build takes about 5 to 10 minutes.

---

## Before you start

- A **personal** GitHub account. Create one at [github.com](https://github.com/) if you do not have one.
- A web browser (Chrome, Edge or Firefox).

**About cost:** GitHub gives every personal account a free monthly quota for Codespaces. On the 2-core machine that we use, this is about **60 hours per month**. If you use all of the quota and have no payment method on your account, GitHub stops your codespace. It does not charge you.

---

## Step 1: Create your own repository from the template

1. Go to **https://github.com/datngu/workshop-template**.
2. Click **Use this template**, then click **Create a new repository**.

![Create a new repository from the template](docs/images/01-create-from-template.png)

Do **not** select **Open in a codespace**. If you use that option, your work is not saved to a repository, and you can lose it.

---

## Step 2: Name your repository

1. Make sure that **Owner** shows your own GitHub account.
2. In **Repository name**, type a name, for example `workshop-yourname`.
3. You can make the repository public or private.

![Type a repository name](docs/images/02-repository-name.png)

4. Leave all other settings as they are. Scroll down and click **Create repository**.

![Click Create repository](docs/images/03-create-repository.png)

---

## Step 3: Create your codespace

In **your new repository**:

1. Click the green **Code** button.
2. Select the **Codespaces** tab.
3. Click **Create codespace on main**.

![Create a codespace](docs/images/04-create-codespace.png)

A new browser tab opens with VS Code. The first build installs all tools and takes about 5 to 10 minutes. Wait until the terminal shows **Finished configuring codespace**.

---

## Step 4: Trust the folder

When VS Code asks *"Do you trust the authors of the files in this folder?"*, click **Trust Folder & Continue**.

![Trust the folder](docs/images/05-trust-folder.png)

---

## Step 5: Check your environment

Click the **+** icon in the terminal panel to open a new terminal. Copy these commands, paste them into the terminal, and press Enter:

```sh
which python
python --version
samtools --version | head -1
bcftools --version | head -1
plink --version
plink2 --version
R --version | head -1
claude --version
opencode --version
cat ~/setup-warnings.txt
```

![Check the environment](docs/images/06-check-environment.png)

Your output must look like the image above:

- The first line is `/home/vscode/.venv/bin/python`.
- Each tool prints a version number.
- The last line says `No such file or directory`. This is correct. It means that the setup had no warnings.

If a command fails, see [Troubleshooting](#troubleshooting).

**Your setup is now complete.** Stop your codespace until the workshop (see [Stop your codespace](#stop-your-codespace-when-you-finish)).

---

## Working in your codespace

Your codespace is a normal Linux machine. You can:

- Run code in the terminal, for example `python script.py`, `Rscript analysis.R` or `plink ...`.
- Open images, PDFs and Jupyter notebooks (`.ipynb`) in the Explorer panel on the left.
- Install more Python packages with `pip install`, and system tools with `sudo apt install`.

**Save your work to GitHub** often:

```sh
git add .
git commit -m "Describe your change"
git push
```

Git is already connected to your GitHub account. You do not need to set up SSH keys or tokens.

**Important:**

- Keep your code and data in `/workspaces/<your-repo-name>`. Files and packages outside this folder can be lost if the codespace is rebuilt.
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

To stop it:

1. Go to **https://github.com/codespaces**.
2. Click **⋯** next to your codespace.
3. Click **Stop codespace**.

![Stop the codespace](docs/images/07-stop-codespace.png)

You can also stop it from VS Code: press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) and select **Codespaces: Stop Current Codespace**.

When you stop a codespace, your files and installed tools stay. To start it again, go to **https://github.com/codespaces** and click your codespace.

**Tip:** Set a shorter idle timeout (for example 15 minutes) at **https://github.com/settings/codespaces** → **Default idle timeout**.

---

## Troubleshooting

**A tool shows `command not found`**
The setup can still be running. Wait until the build is complete, then open a new terminal (click **+** in the terminal panel). Also run `cat ~/setup-warnings.txt` to see if a package failed to install.

**The codespace build failed**
Press `Ctrl+Shift+P` (Mac: `Cmd+Shift+P`) and select **Codespaces: View Creation Log**. Send a screenshot of the error to the workshop organizers.

**An analysis is too slow or runs out of memory**
Go to **https://github.com/codespaces**, click **⋯** next to your codespace, and select **Change machine type**. Select the 4-core machine. This uses your quota twice as fast, so change back when you finish.

**GitHub says that you have used all of your quota**
Contact the workshop organizers.
