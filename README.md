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

## What the start script sets up for you

You don’t need to change any of these. They explain what you see.

1. **n8n 3.4.3.** Every learner gets the same version, so the screens match the plan’s steps and screenshots.
2. **Indian time.** n8n uses Asia/Kolkata time for dates and schedules.
3. **Your Codespace address.** Form links and approval links in n8n use your `-5678.app.github.dev` address, not `localhost`.
4. **Live updates that work in a Codespace.** Without this setting, n8n shows “Connection lost” and doesn’t update the screen while a workflow runs.
5. **Forms that can reach your n8n.** Without this setting, a form shows “Problem submitting response” when you click Submit.

Why item 5 is needed:

1. GitHub keeps your n8n private. Before a request reaches n8n, GitHub checks that it comes from you, signed in to GitHub.
2. n8n normally opens each form in a separate, sealed area of the browser, for safety.
3. A form in that sealed area can’t show GitHub that it comes from you. So GitHub blocks it, and the answers never reach n8n.
4. The start script turns off the sealed area for n8n’s own form pages. Your forms then reach n8n, and your n8n stays private.

The sealed area protects you from harmful pages that a workflow might show. In this plan, you build every workflow yourself, so the risk is very low. Don’t import workflows from people you don’t trust.

## If something goes wrong

If n8n shows “Connection lost”, or a form shows “Problem submitting response”, your Codespace may have an older start script. Update it:

1. Open your Codespace from github.com/codespaces.
2. Click in the TERMINAL tab at the bottom.
3. Type `git pull` and press Enter. The terminal lists the files that changed.
4. Type `docker rm -f n8n` and press Enter. The terminal prints `n8n`. This removes the n8n program only. Your workflows, tables and owner account stay.
5. Type `bash .devcontainer/start-n8n.sh` and press Enter. After about 1 minute, the terminal says “n8n is ready”.
6. Reload your n8n tab. Sign in with your owner account if n8n asks.
7. If a form still shows “Problem submitting response”, your browser is showing an old copy of the form. Click in the form window and press Ctrl+Shift+R (Cmd+Shift+R on a Mac). Then fill in the form again.

## Your free Codespaces time

| Limit | What it means for you |
|---|---|
| 120 core-hours of free use each month | Your Codespace has 2 cores, so you get 60 hours a month. If you use them up, GitHub stops your Codespace until next month. GitHub doesn’t charge you unless you add a card and raise your spending limit. |
| 15 GB of free storage each month | Keep one Codespace only. Delete any extra ones at github.com/codespaces. |
| Stops after 120 idle minutes | n8n stops with it. Your workflows and tables stay. Open the Codespace again from github.com/codespaces to go on. |
| Deleted after 30 days without use | GitHub deletes the Codespace and your workflows with it. Export your workflows from n8n at the end of each chapter. |

When you finish for the day, open github.com/codespaces, click the … next to your Codespace and pick “Stop codespace”.

## Good to know

- Your n8n address ends with `-5678.app.github.dev`. Only you can open it, while you are signed in to GitHub. Other people can’t open your forms either.
- The start script doesn’t add any AI keys. You add your own key in n8n in chapter 10.
- The Codespace can’t run Ollama, the offline model. To use Ollama, run n8n in Docker Desktop on your own computer. Chapter 5 shows the command.
- If you change files here and commit them, GitHub offers to save them in your own copy (a fork). You don’t need to commit anything for the plan.
- n8n is under the n8n Sustainable Use License. You run your own copy for your own learning. synkup hosts no n8n for you.
