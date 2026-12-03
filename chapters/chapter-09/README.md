# Chapter 9: Prompts for one step: task, input, and format

These are the steps from the “Build it: the Classify and draft node” section of chapter 9 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: the Classify and draft node

Add the AI step to your workflow and write its prompt template. The node runs in chapter 10, after you connect a model.

### Add the node and its prompt

**Step 1.** Click the + after Office chosen. Search for Basic LLM Chain and pick it.

What you see: The node opens. On the canvas, it has a “Model *” connector below it, with a red warning.

**Step 2.** Set “Source for Prompt (User Message)” to “Define below”.

What you see: A “Prompt (User Message)” box shows.

**Step 3.** In the Prompt (User Message) box, click Expression. Type: Topic chosen: {{ $json.topic }} · Message: {{ $json.message }}

What you see: Below the box, n8n shows the filled prompt with Rohan’s topic and message.

**Step 4.** Under “Chat Messages (if Using a Chat Model)”, click “Add prompt”. Set Type Name or ID to System. Paste the system message from the table below.

What you see: The node shows one chat message of type System.

**Step 5.** Close the node and rename it Classify and draft.

What you see: The canvas shows Office chosen joined to Classify and draft.

**The system message to paste**

| Part | Text |
|---|---|
| System message | You help the Greenhill College help desk. Read one student request. Choose one category from this list: Fees, Hostel, Exams, IT account, Scholarship, Other. Write a reply draft under 120 words. Never say a refund is approved. Never ask for a password or OTP. For a forgotten password, point to https://id.greenhill.example.edu/reset. Return exactly two lines: “Category: <category>” and “Draft reply: <text>”. |

Check the filled prompt before you go on. Every gap must hold real text. If the preview shows an empty gap, the field name in the template doesn’t match the item. Drag the field from the input panel instead of typing it.

Don’t run the workflow yet. Classify and draft has no model, so the run stops at this node with an error. Chapter 10 connects one.
