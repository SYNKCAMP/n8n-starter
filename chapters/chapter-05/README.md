# Chapter 5: No-code tools: building with n8n and choosing a tool

These are the steps from the “Build it: open your own n8n in GitHub Codespaces” section of chapter 5 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: open your own n8n in GitHub Codespaces

This section gives you your own n8n in a browser tab. You install nothing and pay nothing. The setup takes about 20 minutes.

You build the help-desk workflow in n8n, one chapter at a time. Your n8n runs in GitHub Codespaces. A Codespace is a small Linux computer on GitHub’s cloud. You open it in your browser.

synkup shares a starter project on GitHub. When you open it in a Codespace, the starter sets up n8n for you. Any laptop or Chromebook with Chrome, Edge or Firefox works. Your laptop needs no free space, because n8n runs on GitHub’s computer.

**The synkup starter project**

| Part | Text |
|---|---|
| Address | https://github.com/SYNKCAMP/n8n-starter |
| What it holds | 1. The setup files that start n8n in your Codespace.<br>2. The practice files for chapters 19 and 20, in the files folder.<br>3. One folder for each chapter from 5 to 21, with that chapter’s steps and screenshots. |
| Who pays | Your Codespace runs in your own GitHub account, on GitHub’s free monthly hours. GitHub asks for no card. synkup can’t see your Codespace. |

### Create a free GitHub account

**Step 1.** If you already have a GitHub account, skip to the next list. Otherwise, open github.com/signup.

What you see: The GitHub sign-up page opens.

**Step 2.** Follow the prompts. Type your email, a password and a username, and pick your country.

What you see: GitHub asks you to verify your email address.

**Step 3.** Open the email from GitHub and verify your address as it asks.

What you see: GitHub opens your dashboard. Your username shows at the top right.

Use an email you check, such as your college email. GitHub sends sign-in codes there. GitHub strongly recommends two-factor authentication (2FA: a password plus a code from an app on your phone). Turn it on when GitHub asks.

### Give your Codespace more idle time

**Step 1.** Click your profile picture at the top right, then Settings.

What you see: Your settings open. A list of sections shows on the left.

**Step 2.** In the list, under “Code, planning, and automation”, click Codespaces.

What you see: The Codespaces settings open.

**Step 3.** Under “Default idle timeout”, type 120 and click Save.

What you see: The box shows 120 minutes.

Do this before you create the Codespace. GitHub stops a Codespace after 30 idle minutes by default. Clicks in the n8n tab don’t count as activity, so a long build could stop halfway. With 120 minutes, it waits 2 hours.

### Open your Codespace

**Step 1.** Open https://github.com/SYNKCAMP/n8n-starter. Click the green Code button, then the Codespaces tab.

What you see: The tab says you have no codespaces yet. A line at the bottom says who pays: it names your own username.

**Step 2.** Click “Create codespace on main”. In some layouts it is a + button.

What you see: A new tab opens and says it is setting up your codespace. After 1 or 2 minutes, a code editor opens with the starter’s README.

**Step 3.** Wait for the start script. Open the TERMINAL tab at the bottom of the editor to watch it.

What you see: The first start downloads n8n, about 2.2 GB, onto GitHub’s computer. It takes 3 to 5 minutes. Then the script prints “n8n is ready” and your n8n address.

**Step 4.** Click “Open in Browser” in the message about port 5678. If you missed it, open the PORTS tab and click the globe icon in the n8n row.

What you see: A new browser tab opens with the page “Set up owner account”. Its address ends with -5678.app.github.dev.

**Step 5.** Fill in your email, first name, last name and a password, then go on.

What you see: n8n opens the n8n Assistant page.

**Step 6.** Click “Set up later in Settings”.

What you see: The home page says “Let’s build your first automation”, with two cards.

**Step 7.** Click “Build a workflow”.

What you see: An empty canvas opens with a large + button that says “Add first step…”.

**Step 8.** Click “My workflow” at the top left. Type Greenhill help desk and press Enter.

What you see: The new name shows at the top. A Publish button shows at the top right, and an Execute button under the canvas.

Bookmark the n8n tab. Only you can open this address, while you are signed in to GitHub. The form tabs in later chapters open in your browser too, so they work the same way.

**Your free Codespaces time**

| Limit | What it means for you |
|---|---|
| 120 core-hours of free use each month | A Codespace with 2 cores uses 2 core-hours each hour. So you get 60 hours a month. If you use them up, GitHub stops your Codespace until next month. It doesn’t charge you, because you added no card. |
| 15 GB of free storage each month | Keep one Codespace only. Delete any extra ones at github.com/codespaces. |
| Stops after 120 idle minutes | n8n stops with it. Your workflows and tables stay. Open the Codespace again to go on. |
| Deleted after 30 days without use | GitHub deletes the Codespace and your workflows with it. Export your workflows at the end of each chapter. Chapter 21 shows how. |

### Stop your Codespace and come back later

**Step 1.** When you finish, open github.com/codespaces. Click the … next to your Codespace and pick “Stop codespace”.

What you see: The Codespace shows as stopped. It uses no free hours while it is stopped.

**Step 2.** Next time, open github.com/codespaces and click your Codespace’s name.

What you see: The editor opens. The start script runs again and prints “n8n is ready” within about 1 minute.

**Step 3.** Open your bookmarked n8n tab.

What you see: n8n asks you to sign in. Use the email and password from your owner account. Your workflows and tables are all there.

The owner account lives in your n8n only. n8n doesn’t send it anywhere. If you forget the password, you can reset n8n from the terminal. The n8n docs on user management show how.

Prefer your own computer? You can run the same n8n in Docker Desktop instead, with about 4 GB of free memory and 3 GB of disk. Install Docker Desktop from docker.com. Then paste the command below into a terminal and open http://localhost:5678. Only this path can use Ollama, the offline model in chapter 10.

**The command for n8n on your own computer**

| Part | Text |
|---|---|
| Command | docker run -it --rm --name n8n -p 5678:5678 -e GENERIC_TIMEZONE="Asia/Kolkata" -e TZ="Asia/Kolkata" -e N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true -v n8n_data:/home/node/.n8n n8nio/n8n:3.4.3 |

Check your setup: your n8n tab shows the empty Greenhill help desk workflow. Chapter 6 adds its first node.
