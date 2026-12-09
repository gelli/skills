---
name: ticket
description: Use when the user asks to write, draft, refine, split, update or create a ticket, issue, story or bug report in a tracker such as Jira, GitHub, GitLab or Linear, or says "write this as a ticket". Produces an imperative title, a Shape Up problem statement, explicit No-gos, real Rabbit holes and Gherkin acceptance criteria; for a bug also steps to reproduce, actual result and expected result. Checks INVEST and splits via SPIDR. Writes to the style rules of writing:technical, follows the tracker profile that the session instructions name, and publishes only after approval.
---

# Ticket

A ticket has up to four parts:

- the **title**
- the **description**: why, scope, risks and links
- the **acceptance criteria**: the Gherkin
- for a bug, the three **bug parts**: steps to reproduce, actual result and expected result

A tracker profile names the place of each part in one tracker. Each part goes only to its place, on create and on every later edit.

Load the skill `writing:technical` before you draft. Section 6 holds its parameters.

## 1. Ground the facts

Every claim in the ticket must come from something you read in this session:
code at a named ref, a PR, an existing ticket, a log, a command output. Drop
a claim you cannot back, or mark it as unverified in one short clause. Name
versions, digests, dates and file paths exactly.

## 2. Find the tracker profile

A tracker profile is a skill that holds the values of one tracker site. These values are:

- the projects
- the place and the format of each ticket part
- the link formats
- the create calls with their known faults
- the read-back checks

- Look in the session instructions for a line that names the tracker profile for the tracker of this ticket. Load that skill before you draft.
- With a profile, follow it for every value that it holds. The profile wins over the defaults in this skill.
- Without a profile, use the tool that the session offers for the tracker. Put all parts into the issue body, in the order of the list below.
- State which profile you use, or that you use none, when you show the draft and again before you publish.

The issue body without a profile has these parts, in this order:

1. The description.
2. `## Acceptance criteria` with the fenced Gherkin.
3. For a bug, `## Steps to reproduce`.
4. For a bug, `## Actual result`.
5. For a bug, `## Expected result`.

## 3. Pick the project

Search recent tickets in the projects that the profile or the user names, with the query of the tracker. Pick the project whose existing tickets cover the same component. Give the user the project with a one-line reason. If two fit equally, ask. With no named project, ask the user.

## 4. Draft

Write two scratchpad files: `<slug>-description.md` and
`<slug>-ac.gherkin`. Show both to the user.

**Title.** Beams rules: imperative mood ("Publish", "Move",
"Remove"), starts with a capital, no trailing period, one outcome. The title
should complete "If applied, this ticket will …". Aim for under 80
characters.

**Description**, in this order, as markdown with `##` headings:

1. `## Why`, a Shape Up problem statement:
   - **Problem.** The current situation and who it hurts, with the concrete
     evidence. Describe the situation first; the solution comes later.
   - **Solution outline**, optional: the fat-marker sketch at the level of
     "which parts change". Leave out step-by-step implementation.
2. `## No-gos`: everything a reader could reasonably expect inside the
   scope that stays out, each with its reason or the ticket it goes to.
   Format: `- **<thing>.** <reason>`.
3. `## Rabbit holes`, only if real: a concrete trap you found in the
   sources (a missing tool in a base image, a misleading log line, an
   ordering constraint), each with its patch. Leave the section out when
   there are none. Generic risks ("could take longer") are not rabbit holes.
4. `## Links`: related tickets and PRs as full URLs.

**Acceptance criteria** (`<slug>-ac.gherkin`), one fenced block:

````
```gherkin
Feature: <outcome>

  Scenario: <happy path>
    Given …
    When …
    Then …
```
````

- Every scenario checks something a tester can observe: an HTTP status, a
  login, a digest, a file's content, a log line. Leave internal steps out.
- At least one **negative scenario**: what must stay untouched, be
  rejected, or keep working for the users the change does not target.
- One scenario per behaviour. Usually three to six scenarios; more hints at
  a split.

### Bug tickets

For issue type Bug, write a third scratchpad file `<slug>-bug.md` with the
three bug parts and show it with the other drafts:

- **Steps to reproduce.** A numbered list a tester can follow without
  reading the code: the starting state (data, status, configuration,
  database type, version), then one user action per step, then where to
  look. Name the variant that does not trigger the bug when the path
  matters ("opening it from the worklist does not trigger the defect").
  Close with one sentence on where the steps come from: replayed in which
  version and environment, or derived from code at a named ref and field
  data. Say plainly when nobody has replayed them.
- **Actual result.** What the user and the database show today: the wrong
  status, the missing row, the error text or the absence of one, and how
  long the damage lasts.
- **Expected result.** The observable correct state after the same steps.
  It must agree with the happy-path Gherkin scenario.

A bug ticket is unfinished while any of the three bug parts is empty.

For INVEST, Small means the fix touches one defect on one path; a second
defect is a second ticket.

The description keeps Why, No-gos, Rabbit holes and Links, and repeats
nothing from the three bug parts. In a bug ticket the Problem paragraph opens
with one sentence naming the defect and pointing to the bug
parts, then gives what the bug parts lack: the cause with its code location,
and the evidence about frequency and customers. The user's steps, the
observed symptoms and the correct end state appear only in the bug parts.

Set `priority` explicitly on create. Propose a level with a
one-line reason and let the user confirm it with the draft.

## 5. Check INVEST, split via SPIDR if it fails

Show the user a short table: each INVEST letter (Independent, Negotiable,
Valuable, Estimable, Small, Testable) with pass or fail and one line why.
Small means one outcome that fits one pull request; for a Bug, one defect
on one path.

If a letter fails, split with SPIDR (Spike, Paths, Interfaces, Data, Rules)
and name the axis you used. Each slice becomes its own ticket that passes
INVEST on its own. Work that leaves this ticket appears in its No-gos as
"separate ticket" and, once created, as a link.

## 6. Write to the style rules

Write every part of the ticket to the skill `writing:technical`, with these parameters:

- Reader: a developer or a tester who has not seen the code or this conversation.
- Term source: the `CONTEXT.md` or the glossary of the project, when one exists.
- Protected text: Gherkin keywords, quoted errors and log lines, code and identifiers.
- Fixed structure: the headings `## Why`, `## No-gos`, `## Rabbit holes` and `## Links`, the bug part names, and the field names of the profile.

The profile supplies the link formats. Without a profile, write each reference as a full URL.

## 7. Publish (only after the user approves the draft)

Creating a ticket publishes it, so wait for an explicit go.

1. State which profile you use, or that you use none.
2. With a profile, follow its create procedure. Without a profile, create the ticket with the tool of the session and the body order of section 2.
3. A part that has its own place never goes into the description, also when the create call fails. When a call fails and the profile names no fallback, stop. Tell the user the error.

## 8. Verify by reading back

Read the ticket back from the tracker. Read the fields that the profile names, or the whole ticket when there is no profile. Then check:

- The acceptance criteria hold every scenario, including the negative one.
- When the profile names a separate place for the acceptance criteria, the description contains no `Feature:`, `Scenario:` or `Given` line. It contains no "Done when" or "Acceptance criteria" heading.
- The links appear on the ticket.
- Bug tickets: each of the three bug parts holds content, and the priority is the one that the user confirmed.

Report to the user: the ticket link, the title, and where the acceptance criteria are. Report a failed check as a failure.

## Updating an existing ticket

Keep the same split of parts on every edit. When a ticket holds a part in the wrong place, move it to its place. Remove it from the wrong place in the same edit. Then read back as in section 8.