# synkup n8n starter

This project gives you your own n8n in GitHub Codespaces, for the synkup plan “Automate Everyday Work with AI”. n8n is a no-code tool for building workflows. A Codespace is a small Linux computer on GitHub’s cloud that you open in your browser.

You install nothing on your laptop. Your Codespace runs in your own GitHub account, on GitHub’s free monthly hours. synkup can’t see it.

## Open your n8n

1. Sign in to GitHub. If you have no account, create a free one at github.com/signup.
2. Click your profile picture, then Settings, then Codespaces. Under “Default idle timeout”, type 120 and click Save.
3. On this page, click the green Code button, then the Codespaces tab.
4. Click “Create codespace on main”.
5. Wait for the editor to open. The TERMINAL tab shows the start script.
   The first start downloads n8n, about 2.2 GB, onto GitHub’s computer. It takes 3 to 5 minutes.
6. When the script prints “n8n is ready”, open the PORTS tab. Click the globe icon in the n8n row.
7. n8n opens on the page “Set up owner account”. Create your owner account.

Chapter 5 of the plan has every step with what you see on screen: [chapters/chapter-05](chapters/chapter-05/README.md).

## What is in this project

| Folder | What it holds |
|---|---|
| `.devcontainer` | The setup files. GitHub reads them to build your Codespace and start n8n 3.4.3 in it. |
| `files` | The practice files: `course_feedback.csv` for chapter 19 and `income_certificate.pdf` for chapter 20. The data is made up. |
| `chapters` | One folder for each chapter from 5 to 21. Each folder holds that chapter’s steps and its screenshots. |

## Your free Codespaces time

| Limit | What it means for you |
|---|---|
| 120 core-hours of free use each month | Your Codespace has 2 cores, so you get 60 hours a month. If you use them up, GitHub stops your Codespace until next month. GitHub doesn’t charge you unless you add a card and raise your spending limit. |
| 15 GB of free storage each month | Keep one Codespace only. Delete any extra ones at github.com/codespaces. |
| Stops after 120 idle minutes | n8n stops with it. Your workflows and tables stay. Open the Codespace again from github.com/codespaces to go on. |
| Deleted after 30 days without use | GitHub deletes the Codespace and your workflows with it. Export your workflows from n8n at the end of each chapter. |

When you finish for the day, open github.com/codespaces, click the … next to your Codespace and pick “Stop codespace”.

## Good to know

- Your n8n address ends with `-5678.app.github.dev`. Only you can open it, while you are signed in to GitHub.
- The start script doesn’t add any AI keys. You add your own key in n8n in chapter 10.
- The Codespace can’t run Ollama, the offline model. To use Ollama, run n8n in Docker Desktop on your own computer. Chapter 5 shows the command.
- If you change files here and commit them, GitHub offers to save them in your own copy (a fork). You don’t need to commit anything for the plan.
- n8n is under the n8n Sustainable Use License. You run your own copy for your own learning. synkup hosts no n8n for you.
