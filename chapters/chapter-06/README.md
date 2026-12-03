# Chapter 6: Form triggers: starting a workflow from the sample form

These are the steps from the “Build it: the Help Desk form” section of chapter 6 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 12 of the 12 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: the Help Desk form

Build the form from this chapter in your own workflow. Then submit Rohan’s request as a test.

### Add the form trigger

**Step 1.** Open the Greenhill help desk workflow. Click “Add first step…”. Search for Form, click n8n Form, then pick “On new n8n Form event”.

What you see: The n8n Form Trigger node opens. On the canvas, its name is “On form submission”.

![Add the form trigger, step 1](images/add-the-form-trigger-1.png)

**Step 2.** Type Greenhill Help Desk in Form Title. In Form Description, type: Send one request per form. The help desk replies within 1 working day.

What you see: The two boxes show “Greenhill Help Desk” and the description.

![Add the form trigger, step 2](images/add-the-form-trigger-2.png)

**Step 3.** Under Form Elements, click “Add Form Element”. Type Full name in the Label box. Keep the Element Type Text Input.

What you see: The first field shows in the list.

![Add the form trigger, step 3](images/add-the-form-trigger-3.png)

**Step 4.** Click “Add Attributes” on the field, pick Required Field, and turn it on.

What you see: The field shows Required Field turned on.

![Add the form trigger, step 4](images/add-the-form-trigger-4.png)

**Step 5.** Add the other four fields the same way, in this order: College email, Roll number, Topic and Message. Pick Email for College email and Textarea for Message.

What you see: The list shows five fields. Each closed field shows its type, such as Email or Dropdown. Each has Required Field on.

![Add the form trigger, step 5](images/add-the-form-trigger-5.png)

**Step 6.** For Topic, pick Dropdown. Add the six options one by one: Fees, Hostel, Exams, IT account, Scholarship, Other.

What you see: The Topic field shows six options.

![Add the form trigger, step 6](images/add-the-form-trigger-6.png)

**Step 7.** Keep Respond When on “Form Is Submitted”. Close the settings.

What you see: The canvas shows one node, “On form submission”.

![Add the form trigger, step 7](images/add-the-form-trigger-7.png)

**Step 8.** Right-click the node and pick Rename. Type Help Desk form and click Rename.

What you see: The node’s name is now Help Desk form.

![Add the form trigger, step 8](images/add-the-form-trigger-8.png)

### Submit Rohan’s request as a test

**Step 1.** Click the Execute button under the canvas.

What you see: A small browser window opens with your form. A banner says “This is a test version of your form”.

![Submit Rohan’s request as a test, step 1](images/submit-rohan-s-request-as-a-test-1.png)

**Step 2.** Fill the form: Full name Rohan Mehta, email rohan.mehta@greenhill.example.edu, roll number GH23CS041, Topic Fees. Paste this message: “I paid my hostel fee twice by UPI on 2 August. ₹42,500 left my account two times. Please refund one payment.” Click Submit.

What you see: The form tab says “Form Submitted” and “Your response has been recorded”.

![Submit Rohan’s request as a test, step 2](images/submit-rohan-s-request-as-a-test-2.png)

**Step 3.** Close the form window. In n8n, double-click the Help Desk form node.

What you see: The output panel shows one item with Rohan’s five answers, submittedAt and formMode.

![Submit Rohan’s request as a test, step 3](images/submit-rohan-s-request-as-a-test-3.png)

**Step 4.** Click the pin icon at the top right of the output panel.

What you see: A banner says “This data is pinned for test executions. Unpin”.

![Submit Rohan’s request as a test, step 4](images/submit-rohan-s-request-as-a-test-4.png)

If the form window says “Problem submitting response”, your Codespace has an older start script. Follow “If something goes wrong” in the starter project’s README. Then click Execute and submit the form again.

Pinned data saves time. With Rohan’s item pinned, Execute runs at once with his answers. It doesn’t wait for a new form. To test a different request, click Unpin in the banner. Pinned data works only in the editor. Students’ runs always use their own answers.

Your workflow sends no email in this plan. So you can use made-up addresses, such as rohan.mehta@greenhill.example.edu, in every test.
