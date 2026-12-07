# Chapter 13: Output checks: catching a bad AI result

These are the steps from the “Build it: Check draft and Save draft” section of chapter 13 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 12 of the 12 steps.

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
| Banned phrases | {{ $json.output.draft_reply.toLowerCase() }} | String: does not match regex | refund[^.]*approved\|approved[^.]*refund\|been approved\|will be refunded\|waived\|(?<!(never\|not\|n't\|n’t) )(send\|share\|reply with) (your\|the) (otp\|password)\|full bank account |

The last row uses a regex (regular expression): a text pattern that n8n looks for in the draft. A `|` sign separates two banned phrases. `[^.]*` stands for any text up to the next full stop. So “refund” and “approved” must be in the same sentence. The part that starts with `(?<!` skips a phrase that comes right after “never”, “not” or “n’t”. So “Never share your OTP” passes, but “Please share your OTP” fails.

### Add Check draft

**Step 1.** Click the + after Classify and draft. Search for If and pick it.

What you see: The If node opens with one empty condition: value1, “is equal to” and value2.

![Add Check draft, step 1](images/add-check-draft-1.png)

**Step 2.** Make the four conditions from the table above. Paste each Value into value1. Click “is equal to”, point at the type, such as Boolean, and pick the Operator, such as “is true”. Click “Add condition” for each new one. Keep the joining word AND.

What you see: The node lists four conditions joined by AND.

![Add Check draft, step 2](images/add-check-draft-2.png)

The screenshot shows an older banned-phrases rule. Type the rule from the table above.

**Step 3.** Click the node name at the top of the panel. Type Check draft and press Enter. Close the node and click Execute under the canvas.

What you see: Check draft shows “1 item” on its true output.

![Add Check draft, step 3](images/add-check-draft-3.png)

### Add Save draft on the true output

**Step 1.** Click the + on the true output. Search for Data table and pick “Update row(s)”. Under Data table, pick Help desk tickets.

What you see: The node shows Conditions with an “Add Condition” button. Values to update lists every column of the table.

![Add Save draft on the true output, step 1](images/add-save-draft-on-the-true-output-1.png)

**Step 2.** Click “Add Condition”. Set Column to ticket_id and keep Equals. In the input panel, scroll down and open Add ticket row. Drag its ticket_id into the Value box.

What you see: The Value box reads {{ $('Add ticket row').item.json.ticket_id }}. The preview under it shows the ticket ID, such as GH-21.

![Add Save draft on the true output, step 2](images/add-save-draft-on-the-true-output-2.png)

**Step 3.** In the input panel, open Office chosen and drag office into the office box. Then drag category, urgent, summary and draft_reply from Check draft, at the top of the input panel, into category_ai, urgent_ai, summary_ai and draft_reply. urgent_ai shows a switch. Drop the field on it and it turns into a box.

What you see: Five column boxes hold expressions. Each preview shows Rohan’s value.

![Add Save draft on the true output, step 3](images/add-save-draft-on-the-true-output-3.png)

**Step 4.** Type Passed in check_result and Drafted in status. Click the bin icon next to each other column to remove it. Rename the node Save draft.

What you see: Save draft fills seven columns.

![Add Save draft on the true output, step 4](images/add-save-draft-on-the-true-output-4.png)

**Step 5.** Click Execute under the canvas. Open the Help desk tickets table.

What you see: Scroll right. The newest row shows status Drafted, the office, the four AI columns and check_result Passed. urgent_ai shows a tick box.

![Add Save draft on the true output, step 5](images/add-save-draft-on-the-true-output-5.png)

### See a draft fail

**Step 1.** Click Execute under the canvas, so Classify and draft has an output. Open Classify and draft. Click the pencil icon above the output panel.

What you see: The output turns into JSON text that you can edit, with Cancel and Save buttons.

![See a draft fail, step 1](images/see-a-draft-fail-1.png)

**Step 2.** Change the draft_reply to “Your refund has been approved.” Click Save.

What you see: n8n pins the output with your change. The banner “This data is pinned for test executions” shows above it.

![See a draft fail, step 2](images/see-a-draft-fail-2.png)

**Step 3.** Click Execute under the canvas.

What you see: Check draft shows “1 item” on its false output. Save draft stays grey, because it doesn’t run.

![See a draft fail, step 3](images/see-a-draft-fail-3.png)

**Step 4.** Open Classify and draft and click Unpin in the banner.

What you see: The banner goes away. The next run calls the model again.

![See a draft fail, step 4](images/see-a-draft-fail-4.png)

The false output goes nowhere yet, so a failed draft stops there. Chapter 18 sends it to Ananya.

A draft can pass all four checks and still be wrong. In tests, a passed draft told the student to write to “fees@greenhill.example.edu”, an address the model made up. That’s why a person approves every draft in chapter 14.
