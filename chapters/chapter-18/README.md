# Chapter 18: Exceptions: handing unusual cases to a person

These are the steps from the “Build it: the exception queue and the error workflow” section of chapter 18 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 16 of the 16 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: the exception queue and the error workflow

Join every exception to one table node. Then make the error workflow and test it with a real form submission.

Three routes lead to a person: an urgent ticket, a failed check and a long message. Each route first adds a reason field. Then all three join one Needs a person node.

### Add the urgent route and the failed-check route

**Step 1.** Hover over the line between Classify and draft and Check draft. Add an If node. Drag urgent (under output) from the input panel into the first box. n8n sets the type to Boolean. Pick is true. Rename the node Urgent?. n8n joins its true output to Check draft. Hover over that line and click the bin icon. Then drag from the false output to Check draft.

What you see: Urgent? has two outputs. Only the false output joins Check draft.

![Add the urgent route and the failed-check route, step 1](images/add-the-urgent-route-and-the-failed-check-route-1.png)

**Step 2.** On the true output of Urgent?, add an Edit Fields node. Add a field reason with the value: Urgent: {{ $json.output.summary }}. Hover over the box and click Expression. Rename it Reason: urgent.

What you see: The node adds the reason to the item.

![Add the urgent route and the failed-check route, step 2](images/add-the-urgent-route-and-the-failed-check-route-2.png)

**Step 3.** On the false output of Check draft, add an Edit Fields node. Add a field reason with the value: Failed check. Rename it Reason: failed check.

What you see: Every exception route now has its own Reason node.

![Add the urgent route and the failed-check route, step 3](images/add-the-urgent-route-and-the-failed-check-route-3.png)

### Add Needs a person

**Step 1.** After Reason: urgent, add Data table “Update row(s)”, matched on ticket_id from Add ticket row. Set status Needs a person, check_result {{ $json.reason }}, and office from Office chosen. For check_result, hover over the box and click Expression. Click the bin icon next to every other column under Values to update. Rename it Needs a person.

What you see: The node fills three columns.

![Add Needs a person, step 1](images/add-needs-a-person-1.png)

**Step 2.** Join Reason: failed check and Reason: long message to Needs a person too.

What you see: Three lines meet at Needs a person.

![Add Needs a person, step 2](images/add-needs-a-person-2.png)

**Step 3.** If Help Desk form is still pinned, right-click it and click Unpin. Click Execute under the canvas. Fill the form: Full name Sneha Kulkarni, email sneha.kulkarni@greenhill.example.edu, roll number GH24IT009, Topic Exams. Type this message: “My hall ticket for the 9 December exam is not on the portal. The exam is in 2 days.” Click Submit.

What you see: Urgent? sends the item down the true output. The row shows Needs a person and “Urgent:” with the summary.

![Add Needs a person, step 3](images/add-needs-a-person-3.png)

Ananya opens the ticket table and filters status Needs a person. This plan sends no alert. Greenhill’s policy says a person acts on an urgent ticket within 1 hour. So someone must check the queue every hour. A real help desk adds an email or chat alert at this point.

### Make the error log

**Step 1.** On the Data tables tab, create a table named Run errors. Add four String columns: workflow, failed_node, error_message and execution_url.

What you see: The empty table shows your four columns. n8n also adds id, createdAt and updatedAt by itself.

![Make the error log, step 1](images/make-the-error-log-1.png)

**Step 2.** Create a new workflow named Help desk errors. Click “Add first step…”, search for Error Trigger and pick it.

What you see: The canvas shows the Error Trigger node.

![Make the error log, step 2](images/make-the-error-log-2.png)

**Step 3.** After it, add Data table “Insert row” for Run errors. Set workflow {{ $json.workflow.name }}, failed_node {{ $json.execution.lastNodeExecuted }}, error_message {{ $json.execution.error.message }} and execution_url {{ $json.execution.url }}. For each box, hover over it and click Expression. Rename it Log the error.

What you see: The workflow has two nodes.

![Make the error log, step 3](images/make-the-error-log-3.png)

**Step 4.** Click Publish, then Publish in the dialog. In the “Workflow published” dialog, click Got it.

What you see: The button reads Published.

![Make the error log, step 4](images/make-the-error-log-4.png)

**Step 5.** Open Greenhill help desk. Click the … menu next to the workflow name and pick Settings.

What you see: The dialog “Workflow settings for Greenhill help desk” opens.

![Make the error log, step 5](images/make-the-error-log-5.png)

**Step 6.** Under “Error Workflow (to notify when this one errors)”, pick Help desk errors. Click Save. Then do the same in Office approval.

What you see: The setting shows Help desk errors.

![Make the error log, step 6](images/make-the-error-log-6.png)

Publish Help desk errors before you pick it. Until then, the list shows it in grey with the hint “Not published. Can be used for manual testing, but must be published before running in production.”

### Test the error workflow

**Step 1.** In Greenhill help desk, change the model name to wrong-model, as in chapter 15. Close the node and open it again. Check that the Model box still shows wrong-model and the Publish button shows a yellow dot. Click Publish, then Publish in the dialog. If a dialog says “You can now make calls to your production Form URL.”, click Got it.

What you see: The button reads Published.

![Test the error workflow, step 1](images/test-the-error-workflow-1.png)

**Step 2.** Open Help Desk form, switch the URL view to Production URL, and open that address in a new tab. Submit a request with a name, email and roll number you haven’t used before.

What you see: The form says “Request received” with a ticket number. The student doesn’t see the error. Tell the student answers the form before the AI step runs.

![Test the error workflow, step 2](images/test-the-error-workflow-2.png)

**Step 3.** Open the Run errors table.

What you see: A row shows Greenhill help desk, Classify and draft, the error message, and a link to the failed run.

![Test the error workflow, step 3](images/test-the-error-workflow-3.png)

**Step 4.** Set the model back and publish again. Open the Help desk tickets table. Tick the failed ticket’s row, click Delete, and confirm.

What you see: The Publish button loses its yellow dot. The failed row is gone. If the student sends the same request again, the repeat check lets it through.

![Test the error workflow, step 4](images/test-the-error-workflow-4.png)

The error workflow runs only for production runs, the ones that students start. A failed test run in the editor doesn’t trigger it. You see that error on the canvas instead.

After any change, the Publish button shows a yellow dot. Students keep getting the old version until you click Publish again.
