# Chapter 21: How it all connects: routing tickets and drafting replies for approval

These are the steps from the “Run it: the eight tickets” section of chapter 21 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Run it: the eight tickets

Publish your workflows and send them the eight tickets from this chapter. Then compare your ticket table with the table above.

### Get ready

**Step 1.** Open the Help desk tickets table. Tick the box at the top left, click Delete, and confirm. Repeat until the table says “No rows”.

What you see: The ticket table is empty. Old test rows can’t make Rohan’s ticket a repeat.

**Step 2.** Open Greenhill help desk and unpin every pinned node. Check that the workflow has no red warnings.

What you see: Every node is grey or green.

**Step 3.** Check that Office approval and Help desk errors show Published. Then click Publish on Greenhill help desk.

What you see: All three workflows show Published.

**Step 4.** Open Help Desk form and switch the URL view to Production URL. Open that address in a new tab.

What you see: The form opens without the “test version” banner.

### Send the eight tickets

**Step 1.** Submit the eight tickets from the table above, one at a time. Reload the form address before each one.

What you see: Each submission shows “Request received” with a ticket number.

**Step 2.** For GH-1046, submit Rohan’s message again with the same roll number and topic.

What you see: The form shows “Request received” with a new number.

**Step 3.** Open the Executions tab of Greenhill help desk.

What you see: Eight runs show, and each one succeeded.

**Step 4.** Open the Help desk tickets table.

What you see: Each row shows a status: Waiting for approval, Needs a person or Rejected.

**Step 5.** For each row at Waiting for approval, open its approval_link. Check the draft against the six checklist items, then pick Approve or Reject.

What you see: Each form says “Form Submitted”.

**Step 6.** Open the ticket table again.

What you see: Each row shows a final status, such as Sent, Rejected or Needs a person.

**Where your results may differ from the table above**

| Ticket | What you may see | Why |
|---|---|---|
| Every ticket | Your ticket IDs are your own run numbers, such as GH-64, GH-66 and GH-67. Some numbers are skipped. | n8n numbers every run. Each Office approval run also takes a number. |
| GH-1041 | You may reject the draft. | The draft may add a line that doesn’t answer Rohan, or an address the model made up. The checklist catches it. |
| GH-1044 | The office shows Student services. category_ai shows Scholarship. The draft may say “[insert last date]”. | The routing rule writes the office. A person forwards the ticket and rejects a draft with a gap. |
| GH-1046 | The office is empty. check_result says “Duplicate of GH-…” with your first ticket’s ID. | Mark duplicate runs before Route by topic. |
| GH-1047 | The ticket may pass the checks and wait for approval. | The model may refuse the order without saying “waived”. Reject it. |
| GH-1048 | The ticket goes straight through. | A timeout happens only when the model service is slow. |

A small model, such as qwen2.5:7b on Ollama, fails more drafts than a large online model. In a test with qwen2.5:7b, the office approved 2 of the 5 drafts that reached it. Rejecting a weak draft is the approval step doing its job.

### Keep a copy of your workflows

**Step 1.** In Greenhill help desk, click the … menu next to the workflow name and pick “Export JSON”.

What you see: Your browser saves the workflow as a JSON file.

**Step 2.** Do the same for Office approval and Help desk errors.

What you see: You have three workflow files. You can import them into any n8n with “Import JSON”.
