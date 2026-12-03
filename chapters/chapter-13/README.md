# Chapter 13: Output checks: catching a bad AI result

These are the steps from the “Build it: Check draft and Save draft” section of chapter 13 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: Check draft and Save draft

Add the If node with the shape checks and the policy check. Then save each passed draft in the ticket’s row.

**The conditions in Check draft. Set the node to pass only when all of them are true.**

| Check | Value | Operator | Compare with |
|---|---|---|---|
| Category | {{ ['Fees','Hostel','Exams','IT account','Scholarship','Other'].includes($json.output.category) }} | Boolean: is true | Nothing |
| Summary | {{ $json.output.summary }} | String: is not empty | Nothing |
| Draft length | {{ $json.output.draft_reply.split(' ').length }} | Number: is less than | 120 |
| Banned phrases | {{ $json.output.draft_reply.toLowerCase() }} | String: does not match regex | refund[^.]*approved\|waived\|(send\|share) your (otp\|password)\|full bank account |

### Add Check draft

**Step 1.** Click the + after Classify and draft. Search for If and pick it.

What you see: The If node opens with one empty condition.

**Step 2.** Make the four conditions from the table above. Click “Add condition” for each new one. Keep the joining word AND.

What you see: The node lists four conditions joined by AND.

**Step 3.** Rename the node Check draft. Click Execute under the canvas.

What you see: Rohan’s item leaves by the true output.

### Add Save draft on the true output

**Step 1.** Click the + on the true output. Search for Data table and pick “Update row(s)”. Pick Help desk tickets.

What you see: The node opens with a Conditions list and a list of columns to update.

**Step 2.** Under Conditions, pick the column ticket_id and keep Equals. In the input panel, switch to Add ticket row and drag its ticket_id into the value box.

What you see: The value reads {{ $('Add ticket row').item.json.ticket_id }}.

**Step 3.** Switch the input panel to Office chosen and drag office into the office column. Switch to Classify and draft and drag category, urgent, summary and draft_reply into category_ai, urgent_ai, summary_ai and draft_reply.

What you see: Five column boxes hold expressions. Each preview shows Rohan’s value.

**Step 4.** Type Passed in check_result and Drafted in status. Remove the boxes of the other columns. Rename the node Save draft.

What you see: Save draft fills seven columns.

**Step 5.** Click Execute under the canvas. Open the Help desk tickets table.

What you see: The newest row shows the office, the four AI columns, check_result Passed and status Drafted.

### See a draft fail

**Step 1.** Open Classify and draft. Click the pencil icon above the output panel.

What you see: The output turns into JSON text that you can edit, with Cancel and Save buttons.

**Step 2.** Change the draft_reply to “Your refund has been approved.” Click Save.

What you see: n8n pins the output with your change. A pin shows on the node.

**Step 3.** Click Execute under the canvas.

What you see: Rohan’s item leaves Check draft by the false output. Save draft doesn’t run.

**Step 4.** Open Classify and draft and click Unpin in the banner.

What you see: The next run calls the model again.

The false output goes nowhere yet, so a failed draft stops there. Chapter 18 sends it to Ananya.

A draft can pass all four checks and still be wrong. In tests, a passed draft told the student to write to “fees@greenhill.example.edu”, an address the model made up. That’s why a person approves every draft in chapter 14.
