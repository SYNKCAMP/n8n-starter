# Chapter 19: Feedback summaries: themes from many replies

These are the steps from the “Build it: a small feedback summary” section of chapter 19 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: a small feedback summary

Build a separate workflow that finds themes in 10 replies, in batches of 5. The same steps work for 180 replies with batches of 30.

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

**Step 2.** On the Data tables tab, click “Create data table”. Type Course feedback, pick “Import CSV”, and drop the file into the box.

What you see: The box shows course_feedback.csv. “My CSV file contains a header row” is ticked.

**Step 3.** Click Create.

What you see: The next dialog says “We found 2 columns and 10 rows”, with reply_id and reply as String.

**Step 4.** Click Create again.

What you see: The table opens with 10 rows.

### Build the workflow

**Step 1.** Create a new workflow named Feedback summary. For the first step, pick “Trigger manually”.

What you see: The canvas shows the manual trigger.

**Step 2.** Add Data table “Get row(s)” for Course feedback. Turn on Return All. Rename it Get replies.

What you see: The node will output 10 items, one for each reply.

**Step 3.** Add an Edit Fields node. Add a field line with the value {{ $json.reply_id }}: {{ $json.reply }}. Rename it Make line.

What you see: Each item gets a line such as “R-009: Lab 3 PCs take 5 minutes to start.”

**Step 4.** Add Loop Over Items. Set Batch Size to 5.

What you see: The node has two outputs: done at the top and loop below.

**Step 5.** On the loop output, add Aggregate. Keep “Individual Fields” and type line as the Input Field Name.

What you see: Each batch becomes one item with a list of 5 lines.

**Step 6.** Add a Basic LLM Chain after Aggregate. Paste the prompt from this chapter, and change {{ $json.replies }} to {{ $json.line }}. Connect your model. Rename it Find themes.

What you see: Join Find themes back to the input of Loop Over Items.

**Step 7.** On the done output, add Aggregate with the Input Field Name text. Rename it Collect themes. After it, add a Basic LLM Chain named Merge themes, with the merge prompt below.

What you see: The done path has two nodes.

**Step 8.** Click Execute under the canvas.

What you see: Find themes runs twice, once for each batch. Merge themes runs once and returns one theme list.

**The merge prompt**

| Part | Text |
|---|---|
| Prompt | You merge theme lists from course feedback. Each list below came from one batch of replies. Join themes with the same meaning and add up their counts. Keep one quote for each theme, with its reply number. Return only JSON with the keys theme, count, quote, reply_number and translation. Theme lists: {{ $json.text }} |

Then do the spot check from this chapter. Pick 3 replies at random. Check that each one fits a theme, and that each quote matches its reply word for word.

In tests, the spot check found three mistakes. A quote with reply number R-102 was really a translation of R-058. A lab theme said 4 replies where 3 fit. Two slide themes stayed apart. With batches of 5, the model also gave each reply its own theme.
