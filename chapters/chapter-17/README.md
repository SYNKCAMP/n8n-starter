# Chapter 17: Data and cost: what you send to the model

These are the steps from the “Build it: mask the message and stop long ones” section of chapter 17 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: mask the message and stop long ones

Add a length check and a masking step between Office chosen and Classify and draft.

### Add Long message?

**Step 1.** Hover over the line between Office chosen and Classify and draft. Click the + and add an If node.

What you see: The If node opens.

**Step 2.** Set the condition {{ $json.message.length }}, Number: is greater than, 2000. Rename it Long message?.

What you see: Long message? has a true output and a false output.

**Step 3.** Join the false output to Classify and draft.

What you see: Short messages go on to the AI step.

**Step 4.** On the true output, add an Edit Fields node. Add a field reason with the value: Long message: over 2,000 characters. Turn on “Include Other Input Fields”. Rename it Reason: long message.

What you see: The node has no next node yet. Chapter 18 joins it to Needs a person.

### Add Mask message

**Step 1.** Hover over the line between Long message? and Classify and draft. Click the + and add an Edit Fields node.

What you see: The Edit Fields node opens.

**Step 2.** Add a field named message. Paste the expression from the table below as its value. Turn on “Include Other Input Fields”. Rename it Mask message.

What you see: The new message field replaces the old one. The other fields stay.

**Step 3.** Unpin Help Desk form. Run the workflow and submit the before-masking message from this chapter, with Topic Fees and a new roll number.

What you see: Mask message’s output reads “My UTR is [UTR]. Call me on [PHONE] or email [EMAIL]”.

**Step 4.** Open the model sub-node under Classify and draft and look at its input.

What you see: The prompt shows only the topic and the masked message. No name, email or roll number reaches the model.

**The masking expression to paste**

| Part | Text |
|---|---|
| message value | {{ $json.message.replace(/\d{12}/g, '[UTR]').replace(/(\+91[ -]?)?\d{5} ?\d{5}/g, '[PHONE]').replace(/\S+@\S+/g, '[EMAIL]') }} |

The expression has three rules. The first replaces any 12 digits in a row. The second replaces a 10-digit Indian mobile number. The third replaces anything with an @ in it, so the full stop after an email goes too. Masking can’t find names, as this chapter shows.
