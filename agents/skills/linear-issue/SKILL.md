---
name: linear-issue
description: Write a Linear issue's title and description, and set assignment, status, project, and labels when creating it. Use whenever asked to create an issue, sub-issue, or follow-up, or to change an existing issue's title or description.
---

When done, give the user a link to each issue created or changed.

## What to write

Title: what changes when the issue is done, or the symptom when the fix
isn't decided.

An issue has two parts. The body above is the core, and every issue has
it. Details go under a `#### Details` heading at the end, and only when
the user has decided them. Details written ahead of the work tend to go
stale before anyone starts, so leave the section out when nothing was
decided.

The core is for whoever picks the issue up later: what they need to
understand it that they can't see elsewhere. Lead with the point: the
title and the first paragraph alone should tell what is wrong or what
changes. The context and evidence come after. Leave out how it will be
built. Linear already shows the status and dates, and they will read the
code as it is then, so leave out the issue's status, the investigation,
option comparisons, line numbers, and the dates decisions were made. Keep
a fact from the code when it changes how the issue reads. Say what is in
and out of scope together, in one place.

When only a problem or symptom is known, say where and when it happens,
and what was and wasn't checked. Add a direction only if one was
discussed: state the change itself as something that could be done (in
Korean, end it with ~할 수 있음), without labelling it an option or
marking it undecided. Keep evidence to what makes the problem and its
scope believable: summarize numbers, and leave out reproduction steps
and case-by-case analysis.

Details hold what the user decided beyond the core, so the work can be
built without asking again. That includes how to verify the work: name a
method only when the user chose it.

Write what the issue will change, not a report of work already done or
how something was found. When something is left for later, say where it
will be decided: later in this issue, or in another one.

When an issue keeps gathering decisions, rewrite it as the current state
instead of appending to it: drop what was superseded and how each
decision was reached.

Mention, as a Linear mention, any issue this one depends on or overlaps
with.

## How to write it

Write the title and description in English, even when the conversation
is in Korean. Use Korean only when the user asks for it.

Write for a quick read. Keep each paragraph to one topic, and put
parallel items in a list rather than a run of sentences. Use no headings
other than Details. Write sentences, not labelled fields, and put a
condition or an exception in its own sentence rather than in parentheses.

Title form:

- English: imperative like a commit subject, or a noun phrase.
- Korean: never "~한다". End an action in ~기, or write a noun phrase
  from terms the product and its UI already use. Don't coin nouns to
  force a noun ending.

In Korean titles and bodies, keep terms that are used in English as
they are (UI labels, product and technical terms); translating them
reads awkwardly.

Body in Korean: mostly terse, and each paragraph in one form. Write a
paragraph in ~다 only when it walks through how a situation unfolds; a
single fact, decision, or task stays terse even in the opening.

In the terse form, when the verb has an action-noun form, end on the
noun itself rather than adding ~함; otherwise end on ~함/~음. Never end
on a bare noun, a particle, or the ㅁ-form of a native Korean verb;
rephrase that sentence around an action noun or a 하다 verb instead.
Write a negative as a predicate (~없음, ~하지 않음), not as a
negative-prefix noun.

## Issue settings

When creating an issue that is an offshoot of the user's current work
(a sub-issue, a follow-up, a prerequisite), judging from the
conversation and the current branch, assign it to the user as "Todo"
and put it in the same project when that fits.

Always inspect the team's existing labels and apply every label that
fits the issue. Do not create a new label unless the user explicitly
asks for one.

A parent issue's scope covers all its sub-issues; when a sub-issue
falls outside it, update the parent.
