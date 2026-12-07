# Chapter 17: Data and cost: what you send to the model

These are the steps from the “Build it: mask the message and stop long ones” section of chapter 17 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 8 of the 8 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: mask the message and stop long ones

Add a length check and a masking step between Office chosen and Classify and draft.

### Add Long message?

**Step 1.** Hover over the line between Office chosen and Classify and draft. Click the + and add an If node.

What you see: The If node opens.

![Add Long message?, step 1](images/add-long-message-1.png)

**Step 2.** Type {{ $json.message.length }} in the first box, hover over it and click Expression. Set Number: is greater than, and type 2000 in the second box. Rename the node Long message?.

What you see: Long message? has a true output and a false output. n8n joins the true output to Classify and draft.

![Add Long message?, step 2](images/add-long-message-2.png)

**Step 3.** Hover over the line from the true output to Classify and draft and click the bin icon. Then drag from the false output to Classify and draft.

What you see: The false output joins Classify and draft. The true output shows a + with nothing after it.

![Add Long message?, step 3](images/add-long-message-3.png)

**Step 4.** On the true output, add an Edit Fields node. Add a field reason with the value: Long message: over 2,000 characters. Turn on “Include Other Input Fields”. Rename it Reason: long message. If the node lands on the model sub-nodes, drag it below Long message?.

What you see: The node has no next node yet. Chapter 18 joins it to Needs a person.

![Add Long message?, step 4](images/add-long-message-4.png)

### Add Mask message

**Step 1.** Hover over the line between Long message? and Classify and draft. Click the + and add an Edit Fields node.

What you see: The Edit Fields node opens.

![Add Mask message, step 1](images/add-mask-message-1.png)

**Step 2.** Add a field named message. Paste the expression from the table below as its value. Then click Expression under the box. Turn on “Include Other Input Fields”. Rename it Mask message.

What you see: The new message field replaces the old one. The other fields stay.

![Add Mask message, step 2](images/add-mask-message-2.png)

**Step 3.** Right-click Help Desk form and click Unpin. Click Execute under the canvas. Fill the form: Full name Rohan Mehta, email rohan.mehta@greenhill.example.edu, roll number GH23CS099, Topic Fees. Type this message: “My UTR is 412345678901. Call me on 98765 43210 or email rohan.m@greenhill.example.edu.” Click Submit. The new roll number keeps the repeat check from stopping the run.

What you see: Mask message’s output reads “My UTR is [UTR]. Call me on [PHONE] or email [EMAIL]”.

![Add Mask message, step 3](images/add-mask-message-3.png)

**Step 4.** Open the model sub-node under Classify and draft. Click JSON above the input to see the whole prompt.

What you see: The line after “Human:” reads “Topic chosen: Fees · Message: My UTR is [UTR]. Call me on [PHONE] or email [EMAIL]”. The prompt shows only the topic and the masked message. It has no name or roll number field. A student can still type a name or roll number into the message. Masking doesn’t catch those.

![Add Mask message, step 4](images/add-mask-message-4.png)

**The masking expression to paste**

| Part | Text |
|---|---|
| message value | {{ $json.message.replace(/\d{12}/g, '[UTR]').replace(/(\+91[ -]?)?\d{5} ?\d{5}/g, '[PHONE]').replace(/\S+@\S+/g, '[EMAIL]') }} |

The expression has three rules. The first replaces any 12 digits in a row. The second replaces a 10-digit Indian mobile number. The third replaces anything with an @ in it, so the full stop after an email goes too. Masking can’t find names, as this chapter shows.
