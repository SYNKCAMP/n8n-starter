# Chapter 19: Feedback summaries: themes from many replies

These are the steps from the “Build it: a small feedback summary” section of chapter 19 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 12 of the 12 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: a small feedback summary

Build a separate workflow that finds themes in 10 replies, in batches of 5. The same steps work for 180 replies with batches of 30. This small build has no quote check, structured output or masking. The sections above describe them for a full version.

**The 10 sample replies in course_feedback.csv**

| reply_id | reply |
|---|---|
| R-009 | Lab 3 PCs take 5 minutes to start. |
| R-031 | Sir’s tree drawings helped me a lot. |
| R-047 | Assignments 2 and 3 are due on the same day. |
| R-058 | Slides pehle share karo please. |
| R-066 | Good course overall. |
| R-081 | The lab has only 30 working PCs for 60 students. |
| R-102 | Please upload the slides before the lecture. |
| R-119 | Explanations are clear but too fast. |
| R-140 | Quiz and assignment in the same week again. |
| R-171 | Two PCs in Lab 3 don’t start at all. |

### Make the Course feedback table

**Step 1.** Open the files folder of the starter project. Click course_feedback.csv, then click the download button at the top right of the file. It has two columns, reply_id and reply.

What you see: The file holds a heading row and 10 replies.

![Make the Course feedback table, step 1](images/make-the-course-feedback-table-1.png)

**Step 2.** On the Data tables tab, click “Create data table”. Type Course feedback, pick “Import CSV”, and drop the file into the box.

What you see: The box shows course_feedback.csv. “My CSV file contains a header row” is ticked.

![Make the Course feedback table, step 2](images/make-the-course-feedback-table-2.png)

**Step 3.** Click Create.

What you see: The next dialog says “We found 2 columns and 10 rows”, with reply_id and reply as String.

![Make the Course feedback table, step 3](images/make-the-course-feedback-table-3.png)

**Step 4.** Click Create again.

What you see: The table opens with 10 rows.

![Make the Course feedback table, step 4](images/make-the-course-feedback-table-4.png)

### Build the workflow

**Step 1.** Create a new workflow named Feedback summary. For the first step, pick “Trigger manually”.

What you see: The canvas shows the manual trigger.

![Build the workflow, step 1](images/build-the-workflow-1.png)

**Step 2.** Add Data table “Get row(s)” for Course feedback. Turn on Return All. Rename it Get replies.

What you see: The node will output 10 items, one for each reply.

![Build the workflow, step 2](images/build-the-workflow-2.png)

**Step 3.** Add an Edit Fields node. Add a field line with the value {{ $json.reply_id }}: {{ $json.reply }}. Rename it Make line.

What you see: Each item gets a line such as “R-009: Lab 3 PCs take 5 minutes to start.”

![Build the workflow, step 3](images/build-the-workflow-3.png)

**Step 4.** Add Loop Over Items. Set Batch Size to 5. n8n also adds a node named Replace Me on the loop output. Click Replace Me and click the bin icon above it. If nodes overlap, click Tidy Up, the last button under the canvas on the left.

What you see: The node has two outputs: done at the top and loop below. After you delete Replace Me, n8n joins the loop output back to Loop Over Items.

![Build the workflow, step 4](images/build-the-workflow-4.png)

**Step 5.** Hover over the line from loop back to Loop Over Items and click +. Add Aggregate. Keep “Individual Fields” and type line as the Input Field Name.

What you see: Each batch becomes one item with a list of 5 lines.

![Build the workflow, step 5](images/build-the-workflow-5.png)

**Step 6.** Hover over the line from Aggregate back to Loop Over Items and click +. Add a Basic LLM Chain. Set Source for Prompt to Define below. Paste the theme prompt from the table below. Hover over the box and click Expression. Click + under Model and add your model. With Gemini, pick Gemini Flash-Lite Latest. Rename it Find themes.

What you see: Find themes joins back to the input of Loop Over Items.

![Build the workflow, step 6](images/build-the-workflow-6.png)

**Step 7.** On the done output, add Aggregate with the Input Field Name text. Rename it Collect themes. After it, add a Basic LLM Chain named Merge themes, with the merge prompt below. Set it up like Find themes, with its own model.

What you see: The done path has two nodes.

![Build the workflow, step 7](images/build-the-workflow-7.png)

**Step 8.** Click Execute under the canvas.

What you see: Find themes runs twice, once for each batch. Merge themes runs once and returns one theme list.

![Build the workflow, step 8](images/build-the-workflow-8.png)

**The theme prompt**

| Part | Text |
|---|---|
| Prompt | You summarise course feedback. Read the numbered replies below. Group them into at most 5 themes. For each theme, give a name under 6 words, the number of replies, and one representative quote. Copy the quote word for word and give its reply number. Keep the quote in its original language and add an English translation. Return only JSON with the keys theme, count, quote, reply_number and translation. Replies: {{ $json.line }} |

**The merge prompt**

| Part | Text |
|---|---|
| Prompt | You merge theme lists from course feedback. Each list below came from one batch of replies. Join themes with the same meaning and add up their counts. Keep one quote for each theme, with its reply number. Return only JSON with the keys theme, count, quote, reply_number and translation. Theme lists: {{ $json.text }} |

If Find themes or Merge themes fails with 429, wait a minute and click Execute again. Chapter 10 explains this error.

Then open Merge themes and do the spot check on its output. Pick 3 replies at random. Check that each one fits a theme, and that each quote matches its reply word for word.

In tests, the spot check found three mistakes. A quote with reply number R-102 was really a translation of R-058. A lab theme said 4 replies where 3 fit. Two slide themes stayed apart. With batches of 5, the model also gave each reply its own theme.
