# Chapter 18: Exceptions: handing unusual cases to a person

These are the steps from the “Build it: the exception queue and the error workflow” section of chapter 18 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: the exception queue and the error workflow

Join every exception to one table node. Then make the error workflow and test it with a real form submission.

Three routes lead to a person: an urgent ticket, a failed check and a long message. Each route first adds a reason field. Then all three join one Needs a person node.

### Add the urgent route and the failed-check route

**Step 1.** Hover over the line between Classify and draft and Check draft. Add an If node. Set {{ $json.output.urgent }}, Boolean: is true. Rename it Urgent?.

What you see: Urgent? has two outputs. Join its false output to Check draft.

**Step 2.** On the true output of Urgent?, add an Edit Fields node. Add a field reason with the value: Urgent: {{ $json.output.summary }}. Rename it Reason: urgent.

What you see: The node adds the reason to the item.

**Step 3.** On the false output of Check draft, add an Edit Fields node. Add a field reason with the value: Failed check. Rename it Reason: failed check.

What you see: Every exception route now has its own Reason node.

### Add Needs a person

**Step 1.** After Reason: urgent, add Data table “Update row(s)”, matched on ticket_id from Add ticket row. Set status Needs a person, check_result {{ $json.reason }}, and office from Office chosen. Rename it Needs a person.

What you see: The node fills three columns.

**Step 2.** Join Reason: failed check and Reason: long message to Needs a person too.

What you see: Three lines meet at Needs a person.

**Step 3.** Unpin Help Desk form. Run the workflow and submit GH-1042’s message with Topic Exams.

What you see: Urgent? sends the item down the true output. The row shows Needs a person and “Urgent:” with the summary.

Ananya opens the ticket table each morning and filters status Needs a person. A college server could also email her from this point.

### Make the error log

**Step 1.** On the Data tables tab, create a table named Run errors. Add four String columns: workflow, failed_node, error_message and execution_url.

What you see: The empty table shows four columns.

**Step 2.** Create a new workflow named Help desk errors. Click “Add first step…”, search for Error Trigger and pick it.

What you see: The canvas shows the Error Trigger node.

**Step 3.** After it, add Data table “Insert row” for Run errors. Set workflow {{ $json.workflow.name }}, failed_node {{ $json.execution.lastNodeExecuted }}, error_message {{ $json.execution.error.message }} and execution_url {{ $json.execution.url }}. Rename it Log the error.

What you see: The workflow has two nodes.

**Step 4.** Click Publish, then Publish in the dialog.

What you see: A message says “Workflow published”. The button now reads Published.

**Step 5.** Open Greenhill help desk. Click the … menu next to the workflow name and pick Settings.

What you see: The dialog “Workflow settings for Greenhill help desk” opens.

**Step 6.** Under “Error Workflow (to notify when this one errors)”, pick Help desk errors. Click Save.

What you see: The setting shows Help desk errors. Do the same in Office approval.

Publish Help desk errors before you pick it. Until then, the list shows it in grey with the hint “Not published. Can be used for manual testing, but must be published before running in production.”

### Test the error workflow

**Step 1.** In Greenhill help desk, change the model name to wrong-model, as in chapter 15. Click Publish, then Publish in the dialog.

What you see: A message says “You can now make calls to your production Form URL.”

**Step 2.** Open Help Desk form, switch the URL view to Production URL, and open that address in a new tab. Submit any request.

What you see: After about 15 seconds, the form says “Problem submitting response. Please try again or contact support if the problem persists.”

**Step 3.** Open the Run errors table.

What you see: A row shows Greenhill help desk, Classify and draft, the error message, and a link to the failed run.

**Step 4.** Set the model back and publish again. In the ticket table, set the failed ticket’s status to Rejected.

What you see: The Publish button loses its yellow dot. If the student sends the same request again, it won’t count as a repeat.

The error workflow runs only for production runs, the ones that students start. A failed test run in the editor doesn’t trigger it. You see that error on the canvas instead.

After any change, the Publish button shows a yellow dot. Students keep getting the old version until you click Publish again.
