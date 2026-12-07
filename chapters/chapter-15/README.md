# Chapter 15: Retries: trying a failed step again safely

These are the steps from the “Build it: turn on retries” section of chapter 15 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 7 of the 7 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: turn on retries

Set retries on the two nodes from the table above. Then see what a permanent error does.

### Turn on retries

**Step 1.** Open Add ticket row and click its Settings tab.

What you see: The tab lists Retry On Fail, Always Output Data, On Error and other settings.

![Turn on retries, step 1](images/turn-on-retries-1.png)

**Step 2.** Turn on Retry On Fail. Max. Tries already shows 3. Change Wait Between Tries (ms) from 1000 to 2000.

What you see: The node’s settings show the three values. The output panel says “This node will automatically retry if it fails”.

![Turn on retries, step 2](images/turn-on-retries-2.png)

**Step 3.** Do the same on Classify and draft, with Wait Between Tries (ms) set to 5000.

What you see: Both nodes now retry up to 3 times.

![Turn on retries, step 3](images/turn-on-retries-3.png)

**Step 4.** Open Office approval. Check that Retry On Fail is off on Ask office to approve and Send reply.

What you see: Both show Retry On Fail off.

![Turn on retries, step 4](images/turn-on-retries-4.png)

### See a permanent error

**Step 1.** Open the model sub-node under Classify and draft. Hover over Model and click Expression above the box. The box now holds the model’s name. Select it all and type a name that doesn’t exist, such as wrong-model.

What you see: The Model box shows wrong-model. A red warning icon says the value is not supported. You can still run the workflow.

![See a permanent error, step 1](images/see-a-permanent-error-1.png)

**Step 2.** Click Execute under the canvas. When Classify and draft turns red, open it to read the full error.

What you see: Classify and draft turns red after about 15 seconds. A message says “The resource you are requesting could not be found”. The model sub-node shows “3 items total”. With Gemini, the full error says “models/wrong-model is not found”. With Ollama, it says “model ‘wrong-model’ not found”.

![See a permanent error, step 2](images/see-a-permanent-error-2.png)

**Step 3.** Switch the Model box back to Fixed. The model list opens. Type part of your model’s name, such as Flash-Lite, and pick it. Run again.

What you see: Every node shows a green tick.

![See a permanent error, step 3](images/see-a-permanent-error-3.png)

All three tries failed in the same way, because a wrong model name is a permanent error. The model sub-node shows 3 runs. Retries waited 10 seconds and fixed nothing. A timeout or status 429 is different. The second or third try often works. If a 429 stays after three tries, wait a minute and run again, or pick another model, as chapter 10 shows.
