# Chapter 16: Duplicates: making sure each reply goes once

These are the steps from the “Build it: catch repeats and check the status before saving the reply” section of chapter 16 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: catch repeats and check the status before saving the reply

Add the repeat check after Tell the student. Then make Office approval check the status before it saves a reply.

The repeat check looks in the ticket table itself. It finds the oldest row with the same roll number, topic and message. If that row isn’t the new ticket, the new ticket is a repeat.

### Add Look for a repeat

**Step 1.** Hover over the line between Tell the student and Route by topic. Click the + and add Data table “Get row(s)” for Help desk tickets.

What you see: The node opens with Must Match and a Conditions list.

**Step 2.** Set Must Match to “All Conditions”. Add three conditions: roll_number, topic and message, each Equals the same column from Add ticket row.

What you see: The three values read {{ $('Add ticket row').item.json.roll_number }} and so on.

**Step 3.** Turn on Order By. Pick createdAt and Ascending. Set Limit to 1. Rename the node Look for a repeat.

What you see: The node will return only the oldest matching row.

**Step 4.** After it, add an If node. Set {{ $json.ticket_id }}, String: is not equal to, the ticket_id from Add ticket row. Rename it Repeat?.

What you see: Repeat? has a true output and a false output.

**Step 5.** Join the false output to Route by topic.

What you see: A new ticket goes on as before.

**Step 6.** On the true output, add Data table “Update row(s)”, matched on ticket_id from Add ticket row. Set status Rejected and check_result Duplicate of {{ $json.ticket_id }}. Rename it Mark duplicate.

What you see: A repeat ends with status Rejected and the original ticket’s ID.

### Check the status before the reply is saved

**Step 1.** Open Office approval. Hover over the line between Approved? and Send reply. Click the + and add Data table “Get row(s)”, matched on ticket_id from Read the ticket. Rename it Read the row.

What you see: The node returns the ticket’s row as it is now.

**Step 2.** After Read the row, add an If node. Set {{ $json.status }}, String: is not equal to, Sent. Rename it Not sent yet?.

What you see: Join its true output to Send reply.

**Step 3.** Publish Office approval.

What you see: A message says “Workflow published”.

### Test the repeat check

**Step 1.** Delete your old test rows in the table, so Rohan’s request is new. Tick the box at the top left, click Delete, and confirm.

What you see: The table says “No rows”. The select box ticks one page of rows at a time, so repeat it if needed.

**Step 2.** Pin Rohan’s item on Help Desk form. Click Execute under the canvas.

What you see: Repeat? sends the item down the false output. The run reaches Send to office.

**Step 3.** Click Execute again with the same pinned item.

What you see: Repeat? sends the item down the true output. The run ends at Mark duplicate.

**Step 4.** Open the table.

What you see: The second row shows status Rejected and check_result “Duplicate of GH-…” with the first row’s ID.

Not sent yet? guards against a double approval. Test it once: set a waiting ticket’s status to Sent by hand in the table, then approve its form. The run stops at Not sent yet?, and no second reply is saved.
