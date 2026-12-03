# Chapter 11: JSON replies: structured output the next step can read

These are the steps from the “Build it: make the model reply in JSON” section of chapter 11 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: make the model reply in JSON

Turn on the output format in Classify and draft, and give it Ananya’s four keys.

### Add the Structured Output Parser

**Step 1.** Open Classify and draft. Turn on “Require Specific Output Format”.

What you see: On the canvas, a second connector shows under the node: Output Parser.

**Step 2.** Click the + on the Output Parser connector. Pick “Structured Output Parser”.

What you see: The parser sub-node opens.

**Step 3.** Set Schema Type to “Generate From JSON Example”. Paste the example from the box below into the JSON Example box.

What you see: The box shows the four keys.

**Step 4.** Open Classify and draft. In the System chat message, delete the last sentence, which asks for two lines.

What you see: The system message ends with the sentence about the reset page.

**Step 5.** Click Execute under the canvas. Open Classify and draft.

What you see: The output panel shows output, with four fields inside: category, urgent, summary and draft_reply.

**The JSON example to paste**

| Part | Text |
|---|---|
| JSON example | { "category": "Fees", "urgent": false, "summary": "Student paid the hostel fee twice by UPI and asks for one refund.", "draft_reply": "Thank you for writing to the Greenhill help desk." } |

The parser adds its own format instructions to the prompt. So the old “Return exactly two lines” sentence must go. Two format rules in one prompt confuse the model.

If the node fails with “Model output doesn’t fit required format”, the model broke the format. On Ollama, check that you picked qwen2.5:7b. In tests, llama3.2:3b wrote "false" in quotes, and qwen2.5:3b left out a key that n8n needs.

Later nodes read each value by its key. For example, {{ $json.output.category }} reads Fees. You don’t need to type this. Drag the field from the input panel, and n8n writes it.
