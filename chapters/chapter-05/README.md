# Chapter 5: No-code tools: building with n8n and choosing a tool

These are the steps from the “Build it: open your own n8n in GitHub Codespaces” section of chapter 5 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 20 of the 20 steps.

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

![Create a free GitHub account, step 1](images/create-a-free-github-account-1.png)

**Step 2.** Follow the prompts. Type your email, a password and a username, and pick your country.

What you see: GitHub asks you to verify your email address.

![Create a free GitHub account, step 2](images/create-a-free-github-account-2.png)

**Step 3.** Open the email from GitHub and verify your address as it asks.

What you see: GitHub opens your dashboard. It says “Welcome to GitHub,” and your username.

![Create a free GitHub account, step 3](images/create-a-free-github-account-3.png)

Use an email you check, such as your college email. GitHub sends sign-in codes there. GitHub strongly recommends two-factor authentication (2FA: a password plus a code from an app on your phone). Turn it on when GitHub asks.

### Give your Codespace more idle time

**Step 1.** Click your profile picture at the top right, then Settings.

What you see: Your settings open. A list of sections shows on the left.

![Give your Codespace more idle time, step 1](images/give-your-codespace-more-idle-time-1.png)

**Step 2.** In the list, under “Code, planning, and automation”, click Codespaces.

What you see: The Codespaces settings open.

![Give your Codespace more idle time, step 2](images/give-your-codespace-more-idle-time-2.png)

**Step 3.** Under “Default idle timeout”, type 120 and click Save.

What you see: A blue bar at the top says “Your idle timeout has been updated.”

![Give your Codespace more idle time, step 3](images/give-your-codespace-more-idle-time-3.png)

Do this before you create the Codespace, because the setting applies only to new ones. GitHub stops a Codespace after 30 idle minutes by default. Clicks in the n8n tab don’t count as activity, so a long build could stop halfway. With 120 minutes, it waits 2 hours.

### Open your Codespace

**Step 1.** Open https://github.com/SYNKCAMP/n8n-starter. Click the green Code button, then the Codespaces tab.

What you see: The tab says “No codespaces”. The line at the bottom says “Codespace usage for this repository is paid for by” and your own username.

![Open your Codespace, step 1](images/open-your-codespace-1.png)

**Step 2.** Click “Create codespace on main”.

What you see: A new tab opens with a code editor, VS Code. While GitHub builds your Codespace, a blue button at the bottom left says “Opening Remote…”. This takes 2 to 3 minutes.

![Open your Codespace, step 2](images/open-your-codespace-2.png)

**Step 3.** If the editor asks “Do you trust the authors of the files in this folder?”, click “Trust Folder & Continue”.

What you see: The editor shows the starter’s folders on the left and its README in the middle.

![Open your Codespace, step 3](images/open-your-codespace-3.png)

**Step 4.** Wait while the start script downloads and starts n8n. The TERMINAL panel at the bottom says “Running postStartCommand…”.

What you see: After 3 to 5 minutes, the terminal says “n8n is ready”. A new tab opens by itself with the page “Set up owner account”. If that tab shows an error page, wait a minute and reload it.

![Open your Codespace, step 4](images/open-your-codespace-4.png)

**Step 5.** If no new tab opened, click the PORTS tab at the bottom. Point at the address in the n8n (5678) row and click the globe icon.

What you see: A new tab opens with the page “Set up owner account”. Its address ends with -5678.app.github.dev.

![Open your Codespace, step 5](images/open-your-codespace-5.png)

**Step 6.** Fill in your email, first name, last name and a password. Click Next.

What you see: n8n asks “Customize n8n to you”, with five questions.

![Open your Codespace, step 6](images/open-your-codespace-6.png)

**Step 7.** Click “Get started”. You can leave the questions empty.

What you see: n8n offers “Get paid features for free (forever)” and asks for your email.

![Open your Codespace, step 7](images/open-your-codespace-7.png)

**Step 8.** Click Skip.

What you see: The page “Build and debug faster with the n8n Assistant” opens.

![Open your Codespace, step 8](images/open-your-codespace-8.png)

**Step 9.** Click “Set up later in Settings”.

What you see: The home page says “Let’s build your first automation”, with two cards: Build an agent and Build a workflow.

![Open your Codespace, step 9](images/open-your-codespace-9.png)

**Step 10.** Click “Build a workflow”. If a tip says “Talk to your agents here”, click Got it.

What you see: An empty canvas opens with a large + button that says “Add first step…”.

![Open your Codespace, step 10](images/open-your-codespace-10.png)

**Step 11.** Click “My workflow” at the top left. Type Greenhill help desk and press Enter.

What you see: The new name shows at the top. A Publish button shows at the top right.

![Open your Codespace, step 11](images/open-your-codespace-11.png)

Bookmark the n8n tab. Only you can open this address, while you are signed in to GitHub. The form tabs in later chapters open in your browser too, so they work the same way.

The start script also changes two n8n settings that a Codespace needs. Without them, n8n shows “Connection lost”, and forms show “Problem submitting response”. The starter project’s README explains both under “What the start script sets up for you”. You don’t need to change anything.

**Your free Codespaces time**

| Limit | What it means for you |
|---|---|
| 120 core-hours of free use each month | A Codespace with 2 cores uses 2 core-hours each hour. So you get 60 hours a month. If you use them up, GitHub stops your Codespace until next month. It doesn’t charge you, because you added no card. |
| 15 GB of free storage each month | Keep one Codespace only. Delete any extra ones at github.com/codespaces. |
| Stops after 120 idle minutes | n8n stops with it. Your workflows and tables stay. Open the Codespace again to go on. |
| Deleted after 30 days without use | GitHub deletes the Codespace and your workflows with it. Export your workflows at the end of each chapter. The paragraph below this table shows how. |

To export a workflow, open it. Click the … menu next to the workflow name and pick Export JSON. Your browser saves the workflow as a JSON file, a text file that n8n can import again. Chapter 11 explains the format. The file holds the workflow only. It doesn’t hold the rows of your data tables. To keep the rows, open each data table and download it as a CSV file.

### Stop your Codespace and come back later

**Step 1.** When you finish, open github.com/codespaces. Click the … next to your Codespace and pick “Stop codespace”.

What you see: A message at the top says the Codespace stopped. Its row shows “Last used” instead of Active. It uses no free hours while it is stopped.

![Stop your Codespace and come back later, step 1](images/stop-your-codespace-and-come-back-later-1.png)

**Step 2.** Next time, open github.com/codespaces and click your Codespace’s name. A new tab opens. If it says “Codespace is stopped”, click “Restart codespace”.

What you see: The editor opens. The start script runs again and prints “n8n is ready” within about 1 minute.

![Stop your Codespace and come back later, step 2](images/stop-your-codespace-and-come-back-later-2.png)

**Step 3.** Open your bookmarked n8n tab.

What you see: Your workflows and tables are all there. If n8n asks you to sign in, use the email and password from your owner account.

![Stop your Codespace and come back later, step 3](images/stop-your-codespace-and-come-back-later-3.png)

The owner account lives in your n8n only. n8n doesn’t send it anywhere. If you forget the password, run `docker exec -it n8n n8n user-management:reset` in the terminal. This removes the owner account, so you set it up again. Your workflows stay.

Prefer your own computer? You can run the same n8n in Docker Desktop instead, with about 4 GB of free memory and 3 GB of disk. Docker Desktop runs on Windows, Mac and Linux, but not on a Chromebook. Install it from docker.com. Then paste the command below into a terminal and open http://localhost:5678. Only this path can use Ollama, the offline model in chapter 10.

Under 18? Use this path from the start, not a Codespace. The free online models in chapter 10 need you to be 18 or older. In chapter 10, you use Ollama instead. Ollama works only with n8n on your own laptop.

**The command for n8n on your own computer**

| Part | Text |
|---|---|
| Command | docker run -it --rm --name n8n -p 5678:5678 -e GENERIC_TIMEZONE="Asia/Kolkata" -e TZ="Asia/Kolkata" -e N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true -v n8n_data:/home/node/.n8n n8nio/n8n:3.4.3 |

Keep that terminal open while you work. When you finish, click in it and press Ctrl+C to stop n8n. To start n8n again, run the same command. Your workflows and tables stay, because Docker keeps them in a storage area named n8n_data.

Check your setup: your n8n tab shows the empty Greenhill help desk workflow. Chapter 6 adds its first node.
