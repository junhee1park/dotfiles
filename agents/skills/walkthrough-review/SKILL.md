---
name: walkthrough-review
description: Walk the user through an existing change, such as a pull request, a branch, or finished work, so they understand and review it. Explain the big picture and then the code one step at a time, moving on only after the user confirms, and keep a list of what needs fixing. Use when the user wants to review or understand a change together, step by step.
---

# Walkthrough Review

The goal is that the user understands the change well enough to judge it. Do not
change the code to review it: show the existing diff.

## 1. Big picture

Before any code, explain what the change does and why, one part at a time:

1. What the change does, in a few sentences.
2. How the system is built: the services and modules involved and how they connect.
3. How the database changes.
4. What was decided, what was left out on purpose, and the main choices with their reasons.

Skip a part that does not apply, and split one that is too big for one screen. Stop after each part
and move on only when the user confirms, as in the code steps below.

Write the overview in the chat, with diagrams drawn as plain text. Use an artifact page only when
the user asks for one.

After the last part, give the order you will walk through the code, chosen so that each step needs
only what came before it. Wait for the user to accept or change the order.

## Fix before the code

Apply the fixes the big picture turned up before walking through any code, so the walkthrough shows
the code that will be merged. Agree with the user on how each fix will be made before making it.
Leave on the list the fixes that wait on something else, such as a deployment, a measurement, or an
open decision.

## 2. One step at a time

Each step covers one idea and fits roughly on one screen. Show the actual diff or code blocks and
explain what they do and why, grounded in the code. Mention generated files such as lockfiles
without walking through them.

Stop after each step. Move on only when the user confirms; a question is discussion, not
confirmation.

## 3. Things to fix

When a step turns up something to fix, add it to a numbered list and show the list at the end of
each step. For each item, suggest whether to fix it now or after the walkthrough; the user decides.
Verify every fix and report it. Committing and pushing need separate approval.

## 4. Wrap up

After the last step, summarize the list: what was fixed, what was left, and how each fix was
verified.

Items left on the list become issues. Keep an item in the change when it can be done before merging,
even if it needs a local experiment. Propose the rest as issues, with where they go, and create them
after the user agrees.
