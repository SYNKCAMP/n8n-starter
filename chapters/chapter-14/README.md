# Chapter 14: Approval steps: a person approves before anything is sent

These are the steps from the “Build it: approval, the reply and Mark as sent” section of chapter 14 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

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

**Step 1.** Hover over the line after Add ticket row and click the +. Search for Form, pick n8n Form, and set Page Type to “Form Ending”.

What you see: The n8n Form node opens. It shows “On n8n Form Submission” set to “Show Completion Screen”.

**Step 2.** Type Request received in Completion Title. In Completion Message, click Expression and type: Your ticket number is {{ $json.ticket_id }}. The office replies within one working day.

What you see: The preview shows the message with “GH-” and a number.

**Step 3.** Rename the node Tell the student.

What you see: The canvas shows Add ticket row, then Tell the student, then Route by topic.

### Build the Office approval workflow

**Step 1.** Go to the Overview page and create a new workflow. Name it Office approval.

What you see: An empty canvas opens.

**Step 2.** Click “Add first step…”. Search for “Executed by Another Workflow” and pick it.

What you see: The node “When Executed by Another Workflow” opens. Input data mode shows “Define using fields below”.

**Step 3.** Under Workflow Input Schema, add one field. Name it ticket_id and keep the Type String.

What you see: The trigger expects one input, ticket_id.

**Step 4.** Add a Data table node, “Get row(s)”, for Help desk tickets. Add the condition ticket_id Equals {{ $json.ticket_id }}. Rename it Read the ticket.

What you see: The node will return the ticket’s row.

**Step 5.** Add a Data table node, “Update row(s)”. Match ticket_id with {{ $('Read the ticket').item.json.ticket_id }}. In approval_link, type {{ $execution.resumeFormUrl }}. Rename it Save approval link.

What you see: The preview of approval_link says it is filled at execution time.

### Add the approval form

**Step 1.** After Save approval link, add a Wait node. Set Resume to “On Form Submitted”.

What you see: The node shows Form Title, Form Description and Form Elements.

**Step 2.** Set Form Title to Approve reply for {{ $('Read the ticket').item.json.ticket_id }}. Paste the description from the table below into Form Description.

What you see: The preview shows the ticket, the summary and the draft.

**Step 3.** Add a Form Element: Label Decision, Element Type Radio Buttons, with the options Approve and Reject. Make it required.

What you see: The form has one required choice.

**Step 4.** Add a second Form Element: Label Your name, Element Type Text Input. Make it required.

What you see: The form has two fields.

**Step 5.** Turn on Limit Wait Time. Pick “After Time Interval”, set Amount to 4 and Unit to Hours. Rename the node Ask office to approve.

What you see: The node waits at most 4 hours.

**The form description to paste**

| Part | Text |
|---|---|
| Form Description | Ticket {{ $('Read the ticket').item.json.ticket_id }} · Topic {{ $('Read the ticket').item.json.topic }}<br><br>Summary: {{ $('Read the ticket').item.json.summary_ai }}<br><br>Draft reply: {{ $('Read the ticket').item.json.draft_reply }}<br><br>Before you approve, check all six items on the approval checklist. |

### Add the nodes after the answer

**Step 1.** After Ask office to approve, add an If node. Set the condition {{ $json.Decision }}, String: is equal to, Approve. Rename it Approved?.

What you see: Approved? has a true output and a false output.

**Step 2.** On the true output, add an Edit Fields node. Add a field reply with the expression from the table below. Turn off “Include Other Input Fields”. Rename it Send reply.

What you see: The preview starts with “Dear Rohan Mehta,” and then the draft.

**Step 3.** After Send reply, add Data table “Update row(s)”, matched on ticket_id from Read the ticket. Set status Sent, reply {{ $json.reply }}, decided_by {{ $('Ask office to approve').item.json['Your name'] }} and sent_at {{ $now.toISO() }}. Rename it Mark as sent.

What you see: Mark as sent fills four columns.

**Step 4.** On the false output of Approved?, add an If node. Set the condition {{ $json.Decision }}, String: exists. Rename it Answered?.

What you see: Answered? splits a Reject from a wait that ran out.

**Step 5.** On the true output of Answered?, add the same kind of Update row(s) node. Set status Rejected and decided_by {{ $json['Your name'] }}. Rename it Mark rejected.

What you see: A rejected draft ends with status Rejected.

**Step 6.** On the false output of Answered?, add one more Update row(s) node. Set status to No answer in 4 hours. Rename it Mark no answer.

What you see: Every way out of the approval step now ends in a node.

**Step 7.** Click Publish at the top right, then Publish in the dialog.

What you see: A message says “Workflow published”.

**The reply expression**

| Part | Text |
|---|---|
| reply value | Dear {{ $('Read the ticket').item.json.name }},<br><br>{{ $('Read the ticket').item.json.draft_reply }} |

### Hand each passed draft to Office approval

**Step 1.** Open Greenhill help desk. Open Save draft and change the status value from Drafted to Waiting for approval.

What you see: Save draft now writes Waiting for approval.

**Step 2.** Click the + after Save draft. Search for “Execute Sub-workflow” and pick it. Under Workflow, pick Office approval from the list.

What you see: The node lists one input from Office approval: ticket_id.

**Step 3.** Drag ticket_id from Add ticket row into the ticket_id box.

What you see: The box reads {{ $('Add ticket row').item.json.ticket_id }}.

**Step 4.** Click “Add option”, pick “Wait For Sub-Workflow Completion”, and turn it off. Rename the node Send to office.

What you see: The help desk starts Office approval and finishes at once.

### Approve Rohan’s reply

**Step 1.** Pin Rohan’s item on Help Desk form again if needed. Click Execute under the canvas.

What you see: A new tab opens with “Request received” and the ticket number. Every node to Send to office shows a green tick.

**Step 2.** Open the Help desk tickets table.

What you see: The newest row shows status Waiting for approval and an approval_link.

**Step 3.** Copy the approval_link into a new tab.

What you see: The approval form opens: “Approve reply for GH-…”, with the summary, the draft, Decision and Your name.

**Step 4.** Read the draft against the six checklist items. Pick Approve, type Sunil Patil, and click Submit.

What you see: The form says “Form Submitted”.

**Step 5.** Open the table again.

What you see: The row shows status Sent, decided_by Sunil Patil, a sent_at time, and a reply that starts “Dear Rohan Mehta,”.

Send reply doesn’t email anyone in this plan. It builds the reply text, and Mark as sent saves it in the reply column. A college server would put an email node here, set up with the college’s mail account.

When the wait runs out, Ask office to approve passes on the ticket’s row without a Decision. Answered? sends it to Mark no answer. Test this once: set the limit to 1 minute, run, and don’t answer. Within about two minutes, the row shows No answer in 4 hours. Set the limit back to 4 hours.

The approval form has no box for edits. If a draft needs a change, the office picks Reject. Ananya then writes the reply by hand, or fixes the prompt template.

Publish Office approval again after every change to it. Greenhill help desk can only call a published Office approval.
