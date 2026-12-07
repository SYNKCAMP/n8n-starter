# Chapter 14: Approval steps: a person approves before anything is sent

These are the steps from the “Build it: approval, the reply and Mark as sent” section of chapter 14 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 29 of the 29 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: approval, the reply and Mark as sent

Build a second workflow that asks the office to approve each draft. Then hand every passed draft to it.

The approval runs in its own workflow, Office approval. Here is why. n8n shows every form in one run to the person who sent the first form. With the approval form in the help-desk workflow, Rohan would see the office’s approval form after he submits his request. He could approve his own reply.

**How the two workflows share the work**

| Workflow | What it does |
|---|---|
| Greenhill help desk | 1. Saves the ticket and shows the student a ticket number.<br>2. Routes, drafts and checks the reply.<br>3. Saves the draft and starts Office approval. |
| Office approval | 1. Reads the ticket and saves the approval form’s address in approval_link.<br>2. Waits up to 4 hours for the office to answer.<br>3. Saves the reply and the decision in the ticket’s row. |

### Show the student a ticket number

**Step 1.** Hover over the line after Add ticket row and click the +. Search for Form, pick n8n Form, and then pick “Form Ending” from its list.

What you see: The Form node opens. Page Type shows “Form Ending”. “On n8n Form Submission” shows “Show Completion Screen”.

![Show the student a ticket number, step 1](images/show-the-student-a-ticket-number-1.png)

**Step 2.** Type Request received in Completion Title. Hover over Completion Message and click Expression above the box. Then type: Your ticket number is {{ $json.ticket_id }}. The office replies within one working day. The box adds the closing }} by itself, so don’t type it twice.

What you see: The preview shows the message with “GH-” and a number.

![Show the student a ticket number, step 2](images/show-the-student-a-ticket-number-2.png)

**Step 3.** Rename the node Tell the student.

What you see: The canvas shows Add ticket row, then Tell the student, then Route by topic.

![Show the student a ticket number, step 3](images/show-the-student-a-ticket-number-3.png)

### Build the Office approval workflow

**Step 1.** Go to the Overview page and create a new workflow. Click “My workflow” at the top, type Office approval and press Enter.

What you see: An empty canvas opens with “Add first step…”. The top bar shows Office approval.

![Build the Office approval workflow, step 1](images/build-the-office-approval-workflow-1.png)

**Step 2.** Click “Add first step…”. Don’t search. Pick “When executed by another workflow” from the list.

What you see: The node “When Executed by Another Workflow” opens. Input data mode shows “Define using fields below”.

![Build the Office approval workflow, step 2](images/build-the-office-approval-workflow-2.png)

**Step 3.** Under Workflow Input Schema, add one field. Name it ticket_id and keep the Type String.

What you see: The trigger expects one input, ticket_id.

![Build the Office approval workflow, step 3](images/build-the-office-approval-workflow-3.png)

**Step 4.** Add a Data table node, “Get row(s)”, for Help desk tickets. Add the condition ticket_id Equals {{ $json.ticket_id }}. Rename it Read the ticket.

What you see: The node will return the ticket’s row.

![Build the Office approval workflow, step 4](images/build-the-office-approval-workflow-4.png)

**Step 5.** Add a Data table node, “Update row(s)”. Add a condition: ticket_id Equals {{ $('Read the ticket').item.json.ticket_id }}. Values to update lists every column. Click the bin icon next to each one except approval_link. In approval_link, click Expression and type {{ $execution.resumeFormUrl }}. Rename it Save approval link.

What you see: Values to update shows only approval_link, with the expression in it.

![Build the Office approval workflow, step 5](images/build-the-office-approval-workflow-5.png)

### Add the approval form

**Step 1.** After Save approval link, add a Wait node. Set Resume to “On Form Submitted”.

What you see: The node shows Form Title, Form Description and Form Elements.

![Add the approval form, step 1](images/add-the-approval-form-1.png)

**Step 2.** Click Expression above Form Title and type Approve reply for {{ $('Read the ticket').item.json.ticket_id }}. Paste the description from the table below into Form Description.

What you see: Both boxes turn into expression boxes. The preview fills in after the first run.

![Add the approval form, step 2](images/add-the-approval-form-2.png)

**Step 3.** Click “Add Form Element”. Type Decision in Field Name and pick Radio Buttons in Element Type. Type Approve in “Radio Button Label”. Click “Add Radio Button” and type Reject. Turn on Required Field.

What you see: The form has one required choice.

![Add the approval form, step 3](images/add-the-approval-form-3.png)

**Step 4.** Add a second form element. Type Your name in Field Name and keep Element Type Text Input. Turn on Required Field.

What you see: The form has two fields.

![Add the approval form, step 4](images/add-the-approval-form-4.png)

**Step 5.** Turn on Limit Wait Time. Limit Type already shows “After Time Interval” and Unit shows Hours. Change Amount from 1 to 4. Rename the node Ask office to approve.

What you see: The node waits at most 4 hours.

![Add the approval form, step 5](images/add-the-approval-form-5.png)

**The form description to paste**

| Part | Text |
|---|---|
| Form Description | Ticket {{ $('Read the ticket').item.json.ticket_id }} · Topic {{ $('Read the ticket').item.json.topic }}<br><br>Summary: {{ $('Read the ticket').item.json.summary_ai }}<br><br>Draft reply: {{ $('Read the ticket').item.json.draft_reply }}<br><br>Before you approve, check all six items on the approval checklist. |

### Add the nodes after the answer

**Step 1.** After Ask office to approve, add an If node. Set the condition {{ $json.Decision }}, String: is equal to, Approve. Rename it Approved?.

What you see: Approved? has a true output and a false output.

![Add the nodes after the answer, step 1](images/add-the-nodes-after-the-answer-1.png)

**Step 2.** On the true output, add an Edit Fields node. Add a field reply. Open the full editor with the arrow icon at the bottom right of the value box. Paste the expression from the table below there, so it keeps its line breaks. “Include Other Input Fields” is already off. Rename it Send reply.

What you see: The preview starts with “Dear Rohan Mehta,” and then the draft.

![Add the nodes after the answer, step 2](images/add-the-nodes-after-the-answer-2.png)

**Step 3.** After Send reply, add Data table “Update row(s)”, matched on ticket_id from Read the ticket. Remove every column except status, reply, decided_by and sent_at. Click Expression before you type each expression. Set status Sent, reply {{ $json.reply }}, decided_by {{ $('Ask office to approve').item.json['Your name'] }} and sent_at {{ $now.toISO() }}. Rename it Mark as sent.

What you see: Mark as sent fills four columns.

![Add the nodes after the answer, step 3](images/add-the-nodes-after-the-answer-3.png)

**Step 4.** On the false output of Approved?, add an If node. Set the condition {{ $json.Decision }}, String: exists. Rename it Answered?.

What you see: Answered? splits a Reject from a wait that ran out.

![Add the nodes after the answer, step 4](images/add-the-nodes-after-the-answer-4.png)

**Step 5.** On the true output of Answered?, add the same kind of Update row(s) node. Keep only status and decided_by. Set status Rejected and decided_by {{ $json['Your name'] }}. Rename it Mark rejected.

What you see: A rejected draft ends with status Rejected.

![Add the nodes after the answer, step 5](images/add-the-nodes-after-the-answer-5.png)

**Step 6.** On the false output of Answered?, add one more Update row(s) node, matched on ticket_id from Read the ticket. Keep only status and set it to No answer in 4 hours. Rename it Mark no answer. If nodes sit on top of each other, click the brush icon (Tidy up) at the bottom left.

What you see: Every way out of the approval step now ends in a node.

![Add the nodes after the answer, step 6](images/add-the-nodes-after-the-answer-6.png)

**Step 7.** Click Publish at the top right, then Publish in the dialog. Click “Got it” to close the message.

What you see: A message says “Workflow published”. The button at the top right now reads Published.

![Add the nodes after the answer, step 7](images/add-the-nodes-after-the-answer-7.png)

**The reply expression**

| Part | Text |
|---|---|
| reply value | Dear {{ $('Read the ticket').item.json.name }},<br><br>{{ $('Read the ticket').item.json.draft_reply }} |

### Hand each passed draft to Office approval

**Step 1.** Open Greenhill help desk. Open Save draft and change the status value from Drafted to Waiting for approval.

What you see: Save draft now writes Waiting for approval.

![Hand each passed draft to Office approval, step 1](images/hand-each-passed-draft-to-office-approval-1.png)

**Step 2.** Click the + after Save draft. Search for “Execute Sub-workflow” and pick it. Under Workflow, pick Office approval from the list.

What you see: n8n renames the node “Call 'Office approval'”. Under Workflow Inputs, it lists one input: ticket_id.

![Hand each passed draft to Office approval, step 2](images/hand-each-passed-draft-to-office-approval-2.png)

**Step 3.** In the input panel, scroll down and open Add ticket row. Drag its ticket_id into the ticket_id box.

What you see: The box reads {{ $('Add ticket row').item.json.ticket_id }}.

![Hand each passed draft to Office approval, step 3](images/hand-each-passed-draft-to-office-approval-3.png)

**Step 4.** Click “Add option” and pick “Wait For Sub-Workflow Completion”. It arrives turned on, so click its switch to turn it off. Rename the node Send to office.

What you see: The help desk starts Office approval and finishes at once.

![Hand each passed draft to Office approval, step 4](images/hand-each-passed-draft-to-office-approval-4.png)

### Approve Rohan’s reply

**Step 1.** Pin Rohan’s item on Help Desk form again if needed. Click Execute under the canvas.

What you see: Every node to Send to office shows a green tick. A message says “Workflow executed successfully”. With a pinned item, no new tab opens.

![Approve Rohan’s reply, step 1](images/approve-rohan-s-reply-1.png)

**Step 2.** Open the Help desk tickets table. Type the new ticket number in the Search box at the top. Scroll right.

What you see: The newest row shows status Waiting for approval and an approval_link.

![Approve Rohan’s reply, step 2](images/approve-rohan-s-reply-2.png)

**Step 3.** Copy the whole approval_link into a new tab. It ends with a long signature. A link with part of it missing shows “Invalid Form Link”.

What you see: The approval form opens. Its title is “Approve reply for” and the ticket ID. It shows the summary, the draft, Decision and Your name.

![Approve Rohan’s reply, step 3](images/approve-rohan-s-reply-3.png)

**Step 4.** Read the draft against the six checklist items. Pick Approve, type Sunil Patil, and click Submit.

What you see: The form says “Form Submitted”.

![Approve Rohan’s reply, step 4](images/approve-rohan-s-reply-4.png)

**Step 5.** Open the table again.

What you see: The row shows status Sent, decided_by Sunil Patil, a sent_at time, and a reply that starts “Dear Rohan Mehta,”.

![Approve Rohan’s reply, step 5](images/approve-rohan-s-reply-5.png)

Send reply doesn’t email anyone in this plan. It builds the reply text, and Mark as sent saves it in the reply column. A college server would put an email node here, set up with the college’s mail account.

When the wait runs out, Ask office to approve passes on the ticket’s row without a Decision. Answered? sends it to Mark no answer. Test this once: set Amount to 1 and Unit to Minutes, run, and don’t answer. Within about two minutes, the row shows No answer in 4 hours. Then set Amount back to 4 and Unit back to Hours.

The approval form has no box for edits. If a draft needs a change, the office picks Reject. Ananya then writes the reply by hand, or fixes the prompt template.

Publish Office approval again after every change to it. Greenhill help desk can only call a published Office approval.
