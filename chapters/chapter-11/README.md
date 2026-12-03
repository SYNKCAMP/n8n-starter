# Chapter 11: JSON replies: structured output the next step can read

These are the steps from the “Build it: make the model reply in JSON” section of chapter 11 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 5 of the 5 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: make the model reply in JSON

Turn on the output format in Classify and draft, and give it Ananya’s four keys.

### Add the Structured Output Parser

**Step 1.** Open Classify and draft. Turn on “Require Specific Output Format”.

What you see: On the canvas, a second connector shows under the node: Output Parser.

![Add the Structured Output Parser, step 1](images/add-the-structured-output-parser-1.png)

**Step 2.** Click the + on the Output Parser connector. Pick “Structured Output Parser”.

What you see: A list of three output parsers opens. After you pick one, the Structured Output Parser sub-node opens.

![Add the Structured Output Parser, step 2](images/add-the-structured-output-parser-2.png)

**Step 3.** Schema Type already shows “Generate From JSON Example”. Click in the JSON Example box and select all the sample text. Paste the example from the box below over it.

What you see: The box shows the four keys.

![Add the Structured Output Parser, step 3](images/add-the-structured-output-parser-3.png)

**Step 4.** Open Classify and draft. In the System chat message, delete the last sentence, which asks for two lines.

What you see: The system message ends with the sentence about the reset page.

![Add the Structured Output Parser, step 4](images/add-the-structured-output-parser-4.png)

**Step 5.** Click Execute under the canvas. Open Classify and draft.

What you see: The output panel shows output, with four fields inside: category, urgent, summary and draft_reply.

![Add the Structured Output Parser, step 5](images/add-the-structured-output-parser-5.png)

**The JSON example to paste**

| Part | Text |
|---|---|
| JSON example | { "category": "Fees", "urgent": false, "summary": "Student paid the hostel fee twice by UPI and asks for one refund.", "draft_reply": "Thank you for writing to the Greenhill help desk." } |

The parser adds its own format instructions to the prompt. So the old “Return exactly two lines” sentence must go. Two format rules in one prompt confuse the model.

If the node fails with “Model output doesn’t fit required format”, the model broke the format. On Ollama, check that you picked qwen2.5:7b. In tests, llama3.2:3b wrote "false" in quotes, and qwen2.5:3b left out a key that n8n needs.

Later nodes read each value by its key. For example, {{ $json.output.category }} reads Fees. You don’t need to type this. Drag the field from the input panel, and n8n writes it.
