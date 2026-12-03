# Chapter 9: Prompts for one step: task, input, and format

These are the steps from the “Build it: the Classify and draft node” section of chapter 9 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 5 of the 5 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: the Classify and draft node

Add the AI step to your workflow and write its prompt template. The node runs in chapter 10, after you connect a model.

### Add the node and its prompt

**Step 1.** Click the + after Office chosen. Search for Basic LLM Chain and pick it.

What you see: The node opens. At the bottom of the panel, a “Model *” slot shows with a + button.

![Add the node and its prompt, step 1](images/add-the-node-and-its-prompt-1.png)

**Step 2.** Set “Source for Prompt (User Message)” to “Define below”.

What you see: A “Prompt (User Message)” box shows.

![Add the node and its prompt, step 2](images/add-the-node-and-its-prompt-2.png)

**Step 3.** Point at the Prompt (User Message) box and click Expression. Copy this text and paste it into the box: Topic chosen: {{ $json.topic }} · Message: {{ $json.message }}

What you see: Below the box, n8n shows the filled prompt with Rohan’s topic and message.

![Add the node and its prompt, step 3](images/add-the-node-and-its-prompt-3.png)

**Step 4.** Under “Chat Messages (if Using a Chat Model)”, click “Add prompt”. Type Name or ID already shows System. Paste the system message from the table below into the Message box.

What you see: The node shows Prompt 1, of type System, with your message.

![Add the node and its prompt, step 4](images/add-the-node-and-its-prompt-4.png)

**Step 5.** Click the node name at the top of the panel. Type Classify and draft and press Enter. Close the node.

What you see: The canvas shows Office chosen joined to Classify and draft. The new node has a red warning sign and a “Model*” connector below it.

![Add the node and its prompt, step 5](images/add-the-node-and-its-prompt-5.png)

**The system message to paste**

| Part | Text |
|---|---|
| System message | You help the Greenhill College help desk. Read one student request. Choose one category from this list: Fees, Hostel, Exams, IT account, Scholarship, Other. Write a reply draft under 120 words. Never say a refund is approved. Never ask for a password or OTP. For a forgotten password, point to https://id.greenhill.example.edu/reset. Return exactly two lines: “Category: <category>” and “Draft reply: <text>”. |

Check the filled prompt before you go on. Every gap must hold real text. If the preview shows an empty gap, the field name in the template doesn’t match the item. Drag the field from the input panel instead of typing it. If you type {{ yourself, n8n adds the closing }} for you. Don’t type a second }}.

Don’t run the workflow yet. Classify and draft has no model, so the run stops at this node with an error. Chapter 10 connects one.
