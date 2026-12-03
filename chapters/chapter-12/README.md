# Chapter 12: AI tasks: summarise, classify, and extract

These are the steps from the “Build it: rules for labels and urgent tickets” section of chapter 12 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: rules for labels and urgent tickets

Add three rules to the system message. Then test the step on two hard tickets.

**Add these sentences to the end of the System chat message**

| Rule | Sentence to add |
|---|---|
| Two labels fit | If two labels fit, choose the office that must act first. |
| Missing details | If a detail is not in the message, return an empty value. Never make up a number or a date. |
| Urgent | Set urgent to true if the message mentions an exam within 3 days, a missing hall ticket, or a safety problem in the hostel. Otherwise set it to false. |

### Test the Hinglish ticket and the urgent ticket

**Step 1.** Unpin Help Desk form. Click Execute under the canvas. Submit GH-1044’s message from chapter 21 with Topic Other.

What you see: The form says “Form Submitted”.

**Step 2.** Open Office chosen.

What you see: The office is Student services, because the rule only reads the topic.

**Step 3.** Open Classify and draft.

What you see: The category is Scholarship. The AI step read the message itself.

**Step 4.** Run again with GH-1045’s message: “Water is leaking from the ceiling of room B-214 onto the wiring.” Pick Topic Hostel.

What you see: Classify and draft shows urgent set to true.

**Step 5.** Pin Rohan’s item again before chapter 13.

What you see: Help Desk form shows the pinned banner.

Your results may differ a little, because a model doesn’t always give the same answer. Run each test twice. If urgent is false for the leak, make the urgent sentence more exact, such as naming water leaks.

A draft may still say “[insert last date]” or invent an address. The rule “Never make up a number or a date” cuts this down but doesn’t stop it. The office catches the rest in chapter 14.
