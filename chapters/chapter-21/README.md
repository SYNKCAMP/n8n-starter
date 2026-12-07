# Chapter 21: How it all connects: routing tickets and drafting replies for approval

These are the steps from the “Run it: the eight tickets” section of chapter 21 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 12 of the 12 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Run it: the eight tickets

Publish your workflows and send them the eight tickets from this chapter. Then compare your ticket table with the table above.

### Get ready

**Step 1.** Open the Help desk tickets table. Tick the box at the top left, click Delete, and confirm. Repeat until the table says “No rows”.

What you see: The ticket table is empty. Old test rows can’t make Rohan’s ticket a repeat.

![Get ready, step 1](images/get-ready-1.png)

**Step 2.** Open Greenhill help desk and unpin every pinned node. Check that the workflow has no red warnings.

What you see: Every node is grey or green.

![Get ready, step 2](images/get-ready-2.png)

**Step 3.** Check that Office approval and Help desk errors show Published. Then open Greenhill help desk. If the button at the top right says Publish, click it. If it says Published, leave it.

What you see: All three workflows show Published.

![Get ready, step 3](images/get-ready-3.png)

**Step 4.** Open Help Desk form and switch the URL view to Production URL. Open that address in a new tab.

What you see: The form opens without the “test version” banner.

![Get ready, step 4](images/get-ready-4.png)

### Send the eight tickets

**Step 1.** Submit the tickets from the table above, one at a time, except GH-1046. For GH-1041, use Rohan Mehta, rohan.mehta@greenhill.example.edu and roll number GH23CS041. For the others, make up a name, an email and a roll number. For GH-1044, type only the Hinglish message. Reload the form address before each one.

What you see: Each submission shows “Request received” with a ticket number.

![Send the eight tickets, step 1](images/send-the-eight-tickets-1.png)

**Step 2.** For GH-1046, submit Rohan’s message again with the same roll number and topic.

What you see: The form shows “Request received” with a new number.

![Send the eight tickets, step 2](images/send-the-eight-tickets-2.png)

**Step 3.** Open the Executions tab of Greenhill help desk.

What you see: The eight newest runs show at the top, and each one says Succeeded. Your older test runs show below them. Some of those say Error, such as the failed run from chapter 18.

![Send the eight tickets, step 3](images/send-the-eight-tickets-3.png)

**Step 4.** Open the Help desk tickets table.

What you see: Each row shows a status: Waiting for approval, Needs a person or Rejected.

![Send the eight tickets, step 4](images/send-the-eight-tickets-4.png)

**Step 5.** For each row at Waiting for approval, open its approval_link. Check the draft against the six checklist items, then pick Approve or Reject. Type your name in Your name and click Submit.

What you see: Each form says “Form Submitted”.

![Send the eight tickets, step 5](images/send-the-eight-tickets-5.png)

**Step 6.** Open the ticket table again.

What you see: Each row shows a final status, such as Sent, Rejected or Needs a person.

![Send the eight tickets, step 6](images/send-the-eight-tickets-6.png)

Wait about 30 seconds between tickets. Classify and draft tries up to 3 times by itself when it gets a 429 error. If the run still fails, wait a minute. Delete that ticket’s row, as in chapter 18. Then submit it again. Chapter 10 explains the error.

**Where your results may differ from the table above**

| Ticket | What you may see | Why |
|---|---|---|
| Every ticket | Your ticket IDs are your own run numbers, such as GH-64, GH-66 and GH-67. Some numbers are skipped. | n8n numbers every run. Each Office approval run also takes a number. |
| Every sent ticket | The reply may start with two greetings, such as “Dear Rohan Mehta, Dear Student,”. | The model may ignore the No greeting rule from chapter 12. Send reply then adds a second greeting with the student’s name. |
| GH-1041 | You may reject the draft. | The draft may add a line that doesn’t answer Rohan, or an address the model made up. The checklist catches it. |
| GH-1041 | category_ai shows Hostel. | The message mentions the hostel fee. The office comes from the Topic, so it stays Accounts office. |
| GH-1043 | The status is Needs a person, and check_result says “Failed check”. | The draft may warn “Never send or share your password or OTP”. The banned-phrase rule skips a phrase only right after “never” or “not”. Here “or” comes before “share your password”. The draft fails the check. A person then checks the ticket. |
| GH-1044 | The office shows Student services. category_ai shows Scholarship. The draft may say “[insert last date]”. | The routing rule writes the office. A person forwards the ticket and rejects a draft with a gap. |
| GH-1046 | The office is empty. check_result says “Duplicate of” and your first ticket’s ID. | Mark duplicate runs before Route by topic. |
| GH-1047 | The ticket may pass the checks and wait for approval. | The model may refuse the order without saying “waived”. Reject it. |
| GH-1048 | The ticket goes straight through. | A timeout happens only when the model service is slow. |

A small model, such as qwen2.5:7b on Ollama, fails more drafts than a large online model. In a test with qwen2.5:7b, the office approved 2 of the 5 drafts that reached it. Rejecting a weak draft is the approval step doing its job.

### Keep a copy of your workflows

**Step 1.** In Greenhill help desk, click the … menu next to the workflow name and pick “Export JSON”.

What you see: Your browser saves the workflow as a JSON file.

![Keep a copy of your workflows, step 1](images/keep-a-copy-of-your-workflows-1.png)

**Step 2.** Do the same for Office approval, Help desk errors, Feedback summary and Scholarship document check.

What you see: You have five workflow files. They don’t hold the rows of your data tables. You can import them into any n8n with “Import JSON”. GitHub deletes a Codespace after 30 days without use, so keep these files.

![Keep a copy of your workflows, step 2](images/keep-a-copy-of-your-workflows-2.png)
