# Chapter 8: Routing rules: sending each request to the right office

These are the steps from the “Build it: Route by topic and the office nodes” section of chapter 8 in the synkup plan “Automate Everyday Work with AI”. Screenshots for these steps are coming soon. The steps below are complete without them.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: Route by topic and the office nodes

Add the Switch node from this chapter. Then give each route a small node that names its office.

A Switch node only picks a route. It doesn’t write the office anywhere. So each route ends in an Edit Fields node that adds one field, office, to the item. Chapter 13 writes it into the ticket table.

### Add the Switch node

**Step 1.** Click the + after Add ticket row. Search for Switch and pick it. Keep Mode on Rules.

What you see: The Switch node opens with one routing rule. It has the boxes value1 and value2, with “is equal to” already picked.

**Step 2.** Drag topic from the input panel into value1. Type Fees in value2.

What you see: The rule reads {{ $json.topic }} is equal to Fees.

**Step 3.** Click “Add Routing Rule” four times. Make the rules for Hostel, Exams, IT account and Scholarship the same way.

What you see: The node shows five rules and five outputs.

**Step 4.** Click “Add option” and pick Fallback Output. Set it to “Extra Output”.

What you see: A sixth output, Fallback, shows on the node.

**Step 5.** Rename the node Route by topic and click Execute under the canvas.

What you see: Output 0 shows 1 item, because Rohan picked Fees.

**The six office nodes**

| Route | Node name | office value |
|---|---|---|
| Fees | Office: Accounts | Accounts office |
| Hostel | Office: Hostel | Hostel office |
| Exams | Office: Exams | Exam cell |
| IT account | Office: IT | IT support |
| Scholarship | Office: Scholarship | Scholarship cell |
| Other (the Fallback output) | Office: Student services | Student services |

### Add one office node for each route

**Step 1.** Click the + on output 0. Search for Edit Fields and pick it.

What you see: The Edit Fields (Set) node opens. Its mode is Manual Mapping.

**Step 2.** Click “Add Field”. Name it office and type Accounts office as its value.

What you see: The node lists one field, office.

**Step 3.** Turn on “Include Other Input Fields” and keep All. Rename the node Office: Accounts.

What you see: The output keeps Rohan’s row and adds office.

**Step 4.** Copy the node with Ctrl+C, or Cmd+C on a Mac. Paste it five times. Join each copy to one of the other outputs.

What you see: Each output of Route by topic has its own office node.

**Step 5.** Change the office value and the name of each copy, using the table above.

What you see: The six nodes read Office: Accounts, Office: Hostel, Office: Exams, Office: IT, Office: Scholarship and Office: Student services.

**Step 6.** Add a “No Operation, do nothing” node. Join all six office nodes to it. Rename it Office chosen.

What you see: Six lines meet at Office chosen. Drag nodes apart if their names overlap.

**Step 7.** Click Execute under the canvas.

What you see: Only the Office: Accounts path lights up. Office chosen shows 1 item with office set to Accounts office.

Office chosen does nothing to the item. It joins the six routes into one line again. Later nodes read the office from Office chosen, whichever route the item took.

### Test the fallback route

**Step 1.** Click Unpin in the banner of Help Desk form. Click Execute under the canvas.

What you see: The form opens in a new tab.

**Step 2.** Submit the library card request from this chapter with Topic Other.

What you see: Only the Fallback path lights up. Office chosen shows office set to Student services.

**Step 3.** Pin Rohan’s item again for the next chapters. Submit his request once more, then click the pin icon on Help Desk form.

What you see: The output panel of Help Desk form shows the pinned banner.
