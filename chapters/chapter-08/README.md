# Chapter 8: Routing rules: sending each request to the right office

These are the steps from the “Build it: Route by topic and the office nodes” section of chapter 8 in the synkup plan “Automate Everyday Work with AI”. This folder has screenshots for 15 of the 15 steps.

When a step points to a table “above”, that table is in the same chapter of the plan.

[Back to the starter project](../../README.md)

## Build it: Route by topic and the office nodes

Add the Switch node from this chapter. Then give each route a small node that names its office.

A Switch node only picks a route. It doesn’t write the office anywhere. So each route ends in an Edit Fields node that adds one field, office, to the item. Chapter 13 writes it into the ticket table.

### Add the Switch node

**Step 1.** Click the + after Add ticket row. Search for Switch and pick it. Keep Mode on Rules.

What you see: The Switch node opens with one routing rule. It has the boxes value1 and value2, with “is equal to” already picked.

![Add the Switch node, step 1](images/add-the-switch-node-1.png)

**Step 2.** Drag topic from the input panel into value1. Type Fees in value2.

What you see: The rule reads {{ $json.topic }} is equal to Fees.

![Add the Switch node, step 2](images/add-the-switch-node-2.png)

**Step 3.** Click “Add Routing Rule” four times. Make the rules for Hostel, Exams, IT account and Scholarship the same way.

What you see: The node shows five rules and five outputs.

![Add the Switch node, step 3](images/add-the-switch-node-3.png)

**Step 4.** Click “Add option” and pick Fallback Output. Set it to “Extra Output”.

What you see: A sixth output, Fallback, shows on the node.

![Add the Switch node, step 4](images/add-the-switch-node-4.png)

**Step 5.** Click the node name at the top of the panel. Type Route by topic and press Enter. Close the node and click Execute under the canvas.

What you see: Output 0 shows 1 item, because Rohan picked Fees.

![Add the Switch node, step 5](images/add-the-switch-node-5.png)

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

What you see: The Edit Fields node opens. Its mode is Manual Mapping.

![Add one office node for each route, step 1](images/add-one-office-node-for-each-route-1.png)

**Step 2.** Click “Add Field”. Name it office and type Accounts office as its value.

What you see: The node lists one field, office.

![Add one office node for each route, step 2](images/add-one-office-node-for-each-route-2.png)

**Step 3.** Turn on “Include Other Input Fields” and keep All. Click Execute step. Then click the node name at the top, type Office: Accounts and press Enter.

What you see: The output panel shows Rohan’s row with one more field: office is Accounts office.

![Add one office node for each route, step 3](images/add-one-office-node-for-each-route-3.png)

**Step 4.** Close the node. Click it once and press Ctrl+D, or Cmd+D on a Mac, five times. Each press adds a copy. Drag from an empty output dot of Route by topic to the input dot of one copy. Do this for outputs 1 to 4 and Fallback. Then click Tidy up, the broom button under the canvas.

What you see: Each output of Route by topic has its own office node. The six nodes sit in one column.

![Add one office node for each route, step 4](images/add-one-office-node-for-each-route-4.png)

**Step 5.** Double-click each copy. Change its office value and its name at the top of the panel, using the table above.

What you see: The six nodes read Office: Accounts, Office: Hostel, Office: Exams, Office: IT, Office: Scholarship and Office: Student services.

![Add one office node for each route, step 5](images/add-one-office-node-for-each-route-5.png)

**Step 6.** Click the + after Office: Accounts. Search for No Operation and pick “No Operation, do nothing”. Rename it Office chosen and close it. Drag from the output dot of each other office node to the input dot of Office chosen. If node names overlap, drag the nodes apart.

What you see: Six lines meet at Office chosen.

![Add one office node for each route, step 6](images/add-one-office-node-for-each-route-6.png)

**Step 7.** Click Execute under the canvas. Then double-click Office chosen.

What you see: Only the Office: Accounts path turns green. The output of Office chosen shows 1 item with office set to Accounts office.

![Add one office node for each route, step 7](images/add-one-office-node-for-each-route-7.png)

Office chosen does nothing to the item. It joins the six routes into one line again. Later nodes read the office from Office chosen, whichever route the item took.

### Test the fallback route

**Step 1.** Click Unpin in the banner of Help Desk form. Click Execute under the canvas.

What you see: A small browser window opens with the form.

![Test the fallback route, step 1](images/test-the-fallback-route-1.png)

**Step 2.** Fill the form: Full name Priya Nair, email priya.nair@greenhill.example.edu, roll number GH24EC017, Topic Other. Type this message: “I lost my library card. How do I get a new one?” Click Submit.

What you see: Only the Fallback path turns green, through Office: Student services. Office chosen shows office set to Student services.

![Test the fallback route, step 2](images/test-the-fallback-route-2.png)

**Step 3.** Pin Rohan’s item again for the next chapters. Click Execute under the canvas. Submit the form with Full name Rohan Mehta, email rohan.mehta@greenhill.example.edu, roll number GH23CS041, Topic Fees, and the message “I paid my hostel fee twice by UPI on 2 August. ₹42,500 left my account two times. Please refund one payment.” Then open Help Desk form and click the pin icon.

What you see: The output panel of Help Desk form shows the pinned banner.

![Test the fallback route, step 3](images/test-the-fallback-route-3.png)
