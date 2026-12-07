# Chapter 7: Data tables: saving each form reply as a row

These are the steps from the “Build it: the ticket table and the Add ticket row node” section of chapter 7 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 11 of the 11 steps.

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

String means text. Boolean means true or false.

### Make the table

**Step 1.** Go to the Overview page and open the Data tables tab. Click “Create data table”.

What you see: A dialog opens with “Data table name”, and two choices: “From scratch” and “Import CSV”.

![Make the table, step 1](images/make-the-table-1.png)

**Step 2.** Type Help desk tickets. Keep “From scratch” and click Create.

What you see: An empty table opens. It already has the columns id, createdAt and updatedAt.

![Make the table, step 2](images/make-the-table-2.png)

**Step 3.** Click “Add Column”. Type ticket_id as the Name, keep the Type string, and click Add Column.

What you see: The table shows the new column ticket_id.

![Make the table, step 3](images/make-the-table-3.png)

**Step 4.** Add the other 16 columns from the table above. For urgent_ai, pick boolean as the Type.

What you see: The 17 new columns sit between id and createdAt. Scroll right to see them all.

![Make the table, step 4](images/make-the-table-4.png)

You can also change a value by hand. Double-click its cell in the table, type the new value and press Enter. Chapters 16 and 18 use this.

A column name can’t have spaces. If you type Ticket ID, n8n shows “Invalid column name”. Start with a letter and use only letters, digits and underscores. The table has no “Received at” column, because createdAt already holds the time.

### Add the Add ticket row node

**Step 1.** Open the workflow. Click the + on the right side of the Help Desk form node. Search for Data table and pick “Insert row”.

What you see: The Data table node opens. The input panel on the left shows Rohan’s item.

![Add the Add ticket row node, step 1](images/add-the-add-ticket-row-node-1.png)

**Step 2.** Under Data table, pick Help desk tickets.

What you see: Mapping Column Mode shows “Map Each Column Manually”. The node lists every column under “Values to insert”.

![Add the Add ticket row node, step 2](images/add-the-add-ticket-row-node-2.png)

**Step 3.** Click the ticket_id box, then click Expression above it. Type GH-{{ $execution.id

What you see: n8n adds the closing }} by itself. The preview reads “GH-[filled at execution time]”.

![Add the Add ticket row node, step 3](images/add-the-add-ticket-row-node-3.png)

**Step 4.** Drag each form field from the input panel onto its column: Full name onto name, College email onto email, and so on.

What you see: The boxes show expressions such as {{ $json.Topic }}. A name with a space shows as {{ $json['Full name'] }}. The preview under each box shows Rohan’s value. n8n writes single quotes. Single and double quotes both work.

![Add the Add ticket row node, step 4](images/add-the-add-ticket-row-node-4.png)

**Step 5.** Type New in the status box. Leave the other boxes empty, and click the bin icon next to urgent_ai.

What you see: The urgent_ai box goes away. In the table, the empty columns show Null.

![Add the Add ticket row node, step 5](images/add-the-add-ticket-row-node-5.png)

**Step 6.** Close the node. Right-click it, pick Rename, type Add ticket row and click Rename. Then click Execute under the canvas.

What you see: Add ticket row shows a green tick and “1 item”. The Help Desk form node keeps its pin icon, because n8n reuses Rohan’s pinned answers.

![Add the Add ticket row node, step 6](images/add-the-add-ticket-row-node-6.png)

**Step 7.** Open the Data tables tab and click Help desk tickets.

What you see: Row 1 shows a ticket ID such as GH-2 and Rohan’s answers. Scroll right to see status New. The columns for later chapters show Null.

![Add the Add ticket row node, step 7](images/add-the-add-ticket-row-node-7.png)

Remove the urgent_ai box in this node. A Boolean (true or false) column gets a switch that is off. Without the fix, the node writes false before the AI step runs.

Your ticket ID shows your own run number, such as GH-7, not GH-1041. Every test run adds a row. Add ticket row passes the new row on, with lowercase names such as topic. Later nodes read {{ $json.topic }}, not {{ $json.Topic }}.
