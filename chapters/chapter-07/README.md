# Chapter 7: Data tables: saving each form reply as a row

These are the steps from the “Build it: the ticket table and the Add ticket row node” section of chapter 7 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: the ticket table and the Add ticket row node

Make the ticket table inside n8n. Then add the node that writes each request into it.

n8n keeps small tables of its own, called data tables. A data table works like a sheet with fixed columns. Your workflow reads and writes it with the Data table node. The table stays in your own n8n.

**The 17 columns of the Help desk tickets table**

| Column name | Type | Chapter that fills it | What it holds |
|---|---|---|---|
| ticket_id | String | Chapter 7 | The ticket ID, such as GH-1041. |
| name | String | Chapter 7 | The Full name from the form. |
| email | String | Chapter 7 | The College email from the form. |
| roll_number | String | Chapter 7 | The Roll number from the form. |
| topic | String | Chapter 7 | The Topic the student picked. |
| message | String | Chapter 7 | The Message from the form. |
| status | String | Chapter 7 | The ticket’s stage, such as New or Sent. |
| office | String | Chapter 13 | The office that the routing rule picked. |
| category_ai | String | Chapter 13 | The category that the AI step chose. |
| urgent_ai | Boolean | Chapter 13 | True if the AI step marked the ticket urgent. |
| summary_ai | String | Chapter 13 | The AI step’s one-line summary. |
| draft_reply | String | Chapter 13 | The AI step’s draft reply. |
| check_result | String | Chapter 13 | The result of the checks, such as Passed. |
| approval_link | String | Chapter 14 | The address of the ticket’s approval form. |
| decided_by | String | Chapter 14 | The name of the person who approved or rejected the draft. |
| reply | String | Chapter 14 | The reply as the student gets it. |
| sent_at | String | Chapter 14 | The time the reply was saved as sent. |

### Make the table

**Step 1.** Go to the Overview page and open the Data tables tab. Click “Create data table”.

What you see: A dialog opens with “Data table name”, and two choices: “From scratch” and “Import CSV”.

**Step 2.** Type Help desk tickets. Keep “From scratch” and click Create.

What you see: An empty table opens. It already has the columns id, createdAt and updatedAt.

**Step 3.** Click “Add Column”. Type ticket_id as the Name, keep the Type String, and click Add Column.

What you see: The table shows the new column ticket_id.

**Step 4.** Add the other 16 columns from the table above. Pick Boolean for urgent_ai.

What you see: The table shows 17 columns after updatedAt.

A column name can’t have spaces. If you type Ticket ID, n8n shows “Invalid column name”. Start with a letter and use only letters, digits and underscores. The table has no “Received at” column, because createdAt already holds the time.

### Add the Add ticket row node

**Step 1.** Open the workflow. Click the + on the right side of the Help Desk form node. Search for Data table and pick “Insert row”.

What you see: The Data table node opens. The input panel on the left shows Rohan’s item.

**Step 2.** Under Data table, pick Help desk tickets.

What you see: Mapping Column Mode shows “Map Each Column Manually”. The node lists every column under “Values to insert”.

**Step 3.** Click the ticket_id box, then click Expression above it. Type GH-{{ $execution.id

What you see: n8n adds the closing }} by itself. The preview reads “GH-[filled at execution time]”.

**Step 4.** Drag each form field from the input panel onto its column: Full name onto name, College email onto email, and so on.

What you see: The boxes show expressions such as {{ $json.Topic }}. The preview under each box shows Rohan’s value.

**Step 5.** Type New in the status box. Leave the other boxes empty, and click the bin icon next to urgent_ai.

What you see: The urgent_ai box goes away. The empty boxes stay empty in the table.

**Step 6.** Close the node and rename it Add ticket row. Click Execute under the canvas.

What you see: Both nodes show a green tick. Add ticket row shows “1 item”.

**Step 7.** Open the Data tables tab and click Help desk tickets.

What you see: Row 1 shows a ticket ID such as GH-2, Rohan’s answers and status New.

Remove the urgent_ai box in this node. A Boolean column gets a switch that is off. Without the fix, the node writes false before the AI step runs.

Your ticket ID shows your own run number, such as GH-7, not GH-1041. Every test run adds a row. Add ticket row passes the new row on, with lowercase names such as topic. Later nodes read {{ $json.topic }}, not {{ $json.Topic }}.
