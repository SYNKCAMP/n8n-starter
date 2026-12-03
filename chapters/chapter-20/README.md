# Chapter 20: Document checks: sorting applications for human review

These are the steps from the “Build it: check one income certificate” section of chapter 20 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: check one income certificate

Build a separate workflow that reads one PDF and flags a name that differs from the form.

### Get the test PDF

**Step 1.** Open the files folder of the starter project. Click income_certificate.pdf, then click the download button at the top right of the file.

What you see: The PDF lands in your Downloads folder. It holds four lines: Income certificate. Name: Meera S. Annual family income: Rs 4,50,000. Date of issue: 14 January 2026.

**Step 2.** To make your own instead, type the same four lines in any word processor. Then save or export the page as a PDF.

What you see: A text PDF lands in your Downloads folder.

### Make the Review packets table

**Step 1.** On the Data tables tab, create a table named Review packets. Add five String columns: applicant_name, found_name, income, issue_date and flag.

What you see: The empty table shows five columns.

### Build the workflow

**Step 1.** Create a new workflow named Scholarship document check. Add n8n Form, “On new n8n Form event”, as the first step.

What you see: The Form Trigger node opens.

**Step 2.** Add two fields: Applicant name, type Text Input, and Income certificate, type File. Type .pdf in Accepted File Types. Make both required.

What you see: The form has two fields.

**Step 3.** Click Execute under the canvas. In the form tab, submit the name Meera Sharma and your test PDF.

What you see: The node’s output holds your PDF as a file named Income_certificate. n8n swaps the space in the label for an underscore.

**Step 4.** Add Extract from File and pick “Extract From PDF”. In Input Binary Field, replace data with Income_certificate.

What you see: The node outputs the PDF’s text in a field named text.

**Step 5.** Add a Basic LLM Chain named Read values. Ask it to extract the name, the income and the issue date. Turn on “Require Specific Output Format” with a JSON example of the keys name, income and issue_date. Connect your model.

What you see: The output shows name Meera S., the income and the date.

**Step 6.** Add an If node. Compare {{ $json.output.name }}, String: is equal to, the Applicant name from the form node. Rename it Name matches?.

What you see: Meera’s item leaves by the false output.

**Step 7.** On each output, add an Edit Fields node that sets flag, with “Include Other Input Fields” on. Use None on the true output. Use “The name differs from the form.” on the false output.

What you see: Every item now carries a flag.

**Step 8.** Join both to Data table “Insert row” for Review packets. Map applicant_name from the form node, and the other columns from Read values and the flag. Rename it Add review row.

What you see: The table gets one row: Meera Sharma, Meera S., the income, the date, and “The name differs from the form.”

The workflow flags the name. It doesn’t reject the application. Imran opens the PDF, sees “Meera S.”, and decides.
