# Chapter 16: Duplicates: making sure each reply goes once

These are the steps from the “Build it: catch repeats and check the status before saving the reply” section of chapter 16 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 13 of the 13 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: catch repeats and check the status before saving the reply

Add the repeat check after Tell the student. Then make Office approval check the status before it saves a reply.

The repeat check looks in the ticket table itself. It finds the oldest row with the same roll number, topic and message. If that row isn’t the new ticket, the new ticket is a repeat.

### Add Look for a repeat

**Step 1.** Hover over the line between Tell the student and Route by topic. Click the + and add Data table “Get row(s)” for Help desk tickets.

What you see: The node opens with Must Match and a Conditions list.

![Add Look for a repeat, step 1](images/add-look-for-a-repeat-1.png)

**Step 2.** Set Must Match to “All Conditions”. Add three conditions: roll_number, topic and message, each Equals the same column from Add ticket row. Each new condition starts with the id column. Click Column, type the column’s name and pick it. Then drag the same field from Add ticket row in the input panel into Value.

What you see: The three values read {{ $('Add ticket row').item.json.roll_number }} and so on.

![Add Look for a repeat, step 2](images/add-look-for-a-repeat-2.png)

**Step 3.** Set Limit Per Input Row to 1. Turn on Order By. Order By Column already shows createdAt. Change Order By Direction from Descending to Ascending. Rename the node Look for a repeat. Click Execute step.

What you see: The output shows one row: the oldest ticket with the same roll number, topic and message.

![Add Look for a repeat, step 3](images/add-look-for-a-repeat-3.png)

**Step 4.** After it, add an If node. Set {{ $json.ticket_id }}, String: is not equal to, the ticket_id from Add ticket row. After you drop the second value, check the operator again. It can switch back to “is equal to”. Rename the node Repeat?.

What you see: Repeat? has a true output and a false output. n8n joins the true output to Route by topic.

![Add Look for a repeat, step 4](images/add-look-for-a-repeat-4.png)

**Step 5.** Hover over the line from the true output to Route by topic and click the bin icon. Then drag from the false output to Route by topic.

What you see: The false output joins Route by topic. The true output shows a + with nothing after it.

![Add Look for a repeat, step 5](images/add-look-for-a-repeat-5.png)

**Step 6.** On the true output, add Data table “Update row(s)”, matched on ticket_id from Add ticket row. Under Values to update, click the bin icon next to every column except status and check_result. Set status to Rejected. Type Duplicate of {{ $json.ticket_id }} in check_result, hover over it and click Expression. Check that the box ends with one }}. Rename the node Mark duplicate. Drag it off the office nodes if it lands on top of them.

What you see: A repeat ends with status Rejected and the original ticket’s ID.

![Add Look for a repeat, step 6](images/add-look-for-a-repeat-6.png)

### Check the status before the reply is saved

**Step 1.** Open Office approval. Hover over the line between Approved? and Send reply. Click the + and add Data table “Get row(s)”, matched on ticket_id from Read the ticket. The input panel shows grey Preview fields from an earlier run. You can still drag ticket_id from them. Rename the node Read the row.

What you see: The node returns the ticket’s row as it is now.

![Check the status before the reply is saved, step 1](images/check-the-status-before-the-reply-is-saved-1.png)

**Step 2.** Hover over the line between Read the row and Send reply and click the +. Add an If node. Read the row has no run data yet, so type the value. Type {{ $json.status }} in the first box, hover over it and click Expression. Check that the box ends with one }}. Set String: is not equal to, and type Sent in the second box. Rename the node Not sent yet?.

What you see: n8n joins the true output of Not sent yet? to Send reply. The false output shows a + with nothing after it.

![Check the status before the reply is saved, step 2](images/check-the-status-before-the-reply-is-saved-2.png)

**Step 3.** Publish Office approval. A dialog opens. Click Publish in it.

What you see: The button at the top right now says Published.

![Check the status before the reply is saved, step 3](images/check-the-status-before-the-reply-is-saved-3.png)

### Test the repeat check

**Step 1.** Delete your old test rows in the table, so Rohan’s request is new. Tick the box at the top left, click Delete, and confirm.

What you see: The table says “No rows”. The select box ticks one page of rows at a time, so repeat it if needed.

![Test the repeat check, step 1](images/test-the-repeat-check-1.png)

**Step 2.** Pin Rohan’s item on Help Desk form. Click Execute under the canvas.

What you see: Repeat? sends the item down the false output. The run reaches Send to office.

![Test the repeat check, step 2](images/test-the-repeat-check-2.png)

**Step 3.** Click Execute again with the same pinned item.

What you see: Repeat? sends the item down the true output. The run ends at Mark duplicate.

![Test the repeat check, step 3](images/test-the-repeat-check-3.png)

**Step 4.** Open the table. Scroll right to the status and check_result columns.

What you see: The second row shows status Rejected. Its check_result says “Duplicate of” and the first row’s ID.

![Test the repeat check, step 4](images/test-the-repeat-check-4.png)

Not sent yet? guards against a double approval. Test it once: open the Help desk tickets table. Find a ticket with status Waiting for approval. Its approval form is still open. Double-click its status cell, type Sent and press Enter. Then approve its form. The run stops at Not sent yet?, and no second reply is saved.
