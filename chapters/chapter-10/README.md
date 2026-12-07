# Chapter 10: Model calls: sending a request to a language model

These are the steps from the “Build it: connect a model” section of chapter 10 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 7 of the 17 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: connect a model

Connect a chat model to Classify and draft. Then run the whole workflow on Rohan’s request.

Pick one of three ways. Way 1 and way 2 use an online model with a free API key. An API key is a secret code that lets your n8n use the provider’s model. Way 3 runs a model on your own laptop, with no key. It works only with n8n in Docker Desktop on that laptop. Chapter 5 shows how to start n8n that way. A Codespace is too small to run a model.

**Three ways to connect a model**

| Way | What you need | What to know |
|---|---|---|
| 1. Groq (online) | A free Groq account and an API key from console.groq.com. | The free plan limits how many calls you make each minute. It is enough for this plan. You must be 18 or older to use the free API key. |
| 2. Google Gemini (online) | A Google account and a free API key from Google AI Studio. | The free plan limits calls each minute and each day. Google may use free-plan prompts to improve its models, and people at Google may read them. You must be 18 or older to use the free API key. |
| 3. Ollama (only with n8n on your own laptop) | Ollama from ollama.com, the model qwen2.5:7b (4.7 GB), and about 8 GB of free memory. | Under 18? Use this way, on your own laptop. Nothing leaves your laptop. Each call takes 5 to 15 seconds. Smaller models break the JSON format in chapter 11. |

Check each provider’s free-plan limits on its own site before you start. The limits change. Until chapter 17, the workflow sends each ticket’s Topic and Message exactly as typed. Chapter 17 masks phone numbers, UTRs and emails first. Send only the made-up tickets in this plan.

### Way 1: connect Groq

**Step 1.** Sign in at console.groq.com. If you have no Groq account, create a free one there first. Then open API Keys, create a key, and copy it.

What you see: Groq shows the key once. Keep it somewhere safe.

**Step 2.** In n8n, open the workflow. Click the + on the Model connector under Classify and draft.

What you see: A “Language Models” panel opens with a search box.

**Step 3.** Search for Groq and pick “Groq Chat Model”.

What you see: The sub-node opens. Its Credential box is empty.

**Step 4.** Click “Connect to Groq”. Paste your key in API Key and click Save. After the test message shows, close the dialog.

What you see: The dialog says “Connection tested successfully”.

**Step 5.** In the Model box, pick a model from the list, such as a Llama model.

What you see: The Model box shows the model name.

### Way 2: connect Google Gemini

**Step 1.** Sign in at aistudio.google.com. Create an API key and copy it.

What you see: Google shows the new key.

**Step 2.** In n8n, click the + on the Model connector under Classify and draft. Search for Gemini and pick “Google Gemini Chat Model”.

What you see: The sub-node opens. The Credential box shows the button “Connect to Google Gemini(PaLM) Api”.

![Way 2: connect Google Gemini, step 2](images/way-2-connect-google-gemini-2.png)

**Step 3.** Click the Connect button. Keep the Host as it is. Paste your key in API Key and click Save. After the test message shows, close the dialog.

What you see: The dialog says “Connection tested successfully”.

![Way 2: connect Google Gemini, step 3](images/way-2-connect-google-gemini-3.png)

**Step 4.** n8n fills in a model by itself. Click the Model box, type Flash-Lite Latest and pick “Gemini Flash-Lite Latest”.

What you see: The Model box shows Gemini Flash-Lite Latest.

![Way 2: connect Google Gemini, step 4](images/way-2-connect-google-gemini-4.png)

Google retires older models. A retired name, such as Gemini 2.5 Flash, may fail or switch to a newer model. The names Flash-Lite Latest and Flash Latest always point to a current model. If a run fails with “This model is currently experiencing high demand”, fix it as for a 429 error. The note under “Run the workflow” shows how.

### Way 3: connect Ollama, only with n8n on your own laptop

**Step 1.** Install Ollama from ollama.com. In a terminal, type ollama pull qwen2.5:7b and press Enter.

What you see: The terminal downloads 4.7 GB and prints “success”.

**Step 2.** In n8n, click the + on the Model connector under Classify and draft. Search for Ollama and pick “Ollama Chat Model”.

What you see: The sub-node opens.

**Step 3.** Click “Connect to Ollama”. Change the Base URL to http://host.docker.internal:11434. Click Save, then Retry.

What you see: The dialog says “Connection tested successfully”.

**Step 4.** Close the dialog. If n8n asks “Close without saving?”, click Keep Editing, click Save and close it again. In the Model box, pick qwen2.5:7b.

What you see: The Model box shows qwen2.5:7b. If it shows “Error fetching options”, close the node and open it again.

Inside Docker, localhost means n8n’s own container, not your laptop. The address host.docker.internal reaches your laptop. So the default Base URL, http://localhost:11434, fails with “Couldn’t connect with these settings”.

### Run the workflow

**Step 1.** Open the model sub-node. Click “Add Option” and pick Sampling Temperature. It starts at 0.4 for Gemini, or 0.7 for Groq and Ollama. Change it to 0.2.

What you see: The sub-node shows Sampling Temperature 0.2.

![Run the workflow, step 1](images/run-the-workflow-1.png)

**Step 2.** Click Execute under the canvas.

What you see: Each node on Rohan’s path, through Office: Accounts, shows a green tick. Classify and draft shows 1 item.

![Run the workflow, step 2](images/run-the-workflow-2.png)

**Step 3.** Open Classify and draft and look at the output panel.

What you see: The output has one field, text. It holds two lines: “Category: Fees” and a draft reply for Rohan.

![Run the workflow, step 3](images/run-the-workflow-3.png)

**Step 4.** Open the model sub-node and look at its output.

What you see: Under tokenUsage, it shows the tokens the call used, for example promptTokens 141 and completionTokens 112. Ollama calls the field tokenUsageEstimate.

![Run the workflow, step 4](images/run-the-workflow-4.png)

If a run fails with an error that mentions 429 or “too many requests”, you have hit the free plan’s limit. Wait a minute and click Execute again. If the error comes back, you may have used up the day’s limit. Pick another model in the Model box, or try again the next day. With Gemini, switch between Flash-Lite Latest and Flash Latest.

Run it three times and compare the drafts. The category should stay the same. The wording may change a little, even at temperature 0.2. The draft may also make up details, such as an office email address. Chapters 13 and 14 catch these.
