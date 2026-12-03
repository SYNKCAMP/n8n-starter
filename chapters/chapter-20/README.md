# Chapter 20: Document checks: sorting applications for human review

These are the steps from the “Build it: check one income certificate” section of chapter 20 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 10 of the 11 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: check one income certificate

Build a separate workflow that reads one PDF and flags a name that differs from the form.

### Get the test PDF

**Step 1.** Open the files folder of the starter project. Click income_certificate.pdf, then click the download button at the top right of the file.

What you see: The PDF lands in your Downloads folder. It holds four lines: Income certificate. Name: Meera S. Annual family income: Rs 4,50,000. Date of issue: 14 January 2026.

![Get the test PDF, step 1](images/get-the-test-pdf-1.png)

**Step 2.** To make your own instead, type the same four lines in any word processor. Then save or export the page as a PDF.

What you see: A text PDF lands in your Downloads folder.

### Make the Review packets table

**Step 1.** On the Data tables tab, create a table named Review packets. Add five String columns: applicant_name, found_name, income, issue_date and flag.

What you see: The empty table shows five columns.

![Make the Review packets table, step 1](images/make-the-review-packets-table-1.png)

### Build the workflow

**Step 1.** Create a new workflow named Scholarship document check. Add n8n Form, “On new n8n Form event”, as the first step.

What you see: The node opens. n8n names it On form submission.

![Build the workflow, step 1](images/build-the-workflow-1.png)

**Step 2.** Type Scholarship application in Form Title. n8n needs a title. Add two fields: Applicant name, type Text Input, and Income certificate, type File. On the file field, click Add Attributes and pick Accepted File Types. Type .pdf there. To make a field required, click Add Attributes, pick Required Field and turn it on.

What you see: The form has two fields.

![Build the workflow, step 2](images/build-the-workflow-2.png)

**Step 3.** Click Execute under the canvas. In the form tab, submit the name Meera Sharma and your test PDF.

What you see: The node’s output holds your PDF as a file named Income_certificate. n8n swaps the space in the label for an underscore.

![Build the workflow, step 3](images/build-the-workflow-3.png)

**Step 4.** Add Extract from File and pick “Extract From PDF”. In Input Binary Field, replace data with Income_certificate.

What you see: The node outputs the PDF’s text in a field named text.

![Build the workflow, step 4](images/build-the-workflow-4.png)

**Step 5.**

1. Add a Basic LLM Chain and name it Read values.
2. Set Source for Prompt to Define below.
3. Type this prompt: “Read the income certificate text below. Find the applicant's name, the annual family income and the date of issue. Copy each value exactly as it is written. Text: {{ $json.text }}”
4. Hover over the prompt box and click Expression.
5. Turn on “Require Specific Output Format”.
6. Click + under Output Parser and add Structured Output Parser.
7. In JSON Example, type {"name": "Ravi Kumar", "income": "Rs 2,00,000", "issue_date": "1 March 2025"}.
8. Click + under Model and add your model. With Gemini, pick Gemini Flash-Lite Latest.
9. Click Execute step.

What you see: The output shows name Meera S., the income and the date.

![Build the workflow, step 5](images/build-the-workflow-5.png)

**Step 6.** Add an If node. Compare {{ $json.output.name }}, String: is equal to, the Applicant name from the form node. Drag both fields from the input panel into the two boxes. Rename it Name matches?.

What you see: Meera’s item leaves by the false output.

![Build the workflow, step 6](images/build-the-workflow-6.png)

**Step 7.** On each output, add an Edit Fields node that sets flag, with “Include Other Input Fields” on. Use None on the true output. Use “The name differs from the form.” on the false output.

What you see: Every item now carries a flag.

![Build the workflow, step 7](images/build-the-workflow-7.png)

**Step 8.** After one Edit Fields node, add Data table “Insert row” and pick Review packets. Drag from the other Edit Fields node’s output to the same node. Map applicant_name from the form node, and the other columns from Read values and the flag. Rename it Add review row.

What you see: The table gets one row: Meera Sharma, Meera S., the income, the date, and “The name differs from the form.”

![Build the workflow, step 8](images/build-the-workflow-8.png)

The workflow flags the name. It doesn’t reject the application. Imran opens the PDF, sees “Meera S.”, and decides.
