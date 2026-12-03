# Chapter 15: Retries: trying a failed step again safely

These are the steps from the “Build it: turn on retries” section of chapter 15 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: turn on retries

Set retries on the two nodes from the table above. Then see what a permanent error does.

### Turn on retries

**Step 1.** Open Add ticket row and click its Settings tab.

What you see: The tab lists Retry On Fail, Always Output Data, On Error and other settings.

**Step 2.** Turn on Retry On Fail. Set Max. Tries to 3 and Wait Between Tries (ms) to 2000.

What you see: The node’s settings show the three values.

**Step 3.** Do the same on Classify and draft, with Wait Between Tries (ms) set to 5000.

What you see: Both nodes now retry up to 3 times.

**Step 4.** Open Office approval. Check that Retry On Fail is off on Ask office to approve and Send reply.

What you see: Both show Retry On Fail off.

### See a permanent error

**Step 1.** Open the model sub-node under Classify and draft. Switch the Model box to Expression and type a name that doesn’t exist, such as wrong-model.

What you see: The Model box shows wrong-model.

**Step 2.** Click Execute under the canvas.

What you see: Classify and draft turns red after about 11 seconds. With Ollama, the error says “The resource you are requesting could not be found” and “model ‘wrong-model’ not found”.

**Step 3.** Switch the Model box back to Fixed and pick your model again. Run again.

What you see: Every node shows a green tick.

All three tries failed in the same way, because a wrong model name is a permanent error. The model sub-node shows 3 runs. Retries waited 10 seconds and fixed nothing. A timeout or status 429 is different. The second or third try often works.
