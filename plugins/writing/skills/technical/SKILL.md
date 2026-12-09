---
name: technical
description: Use when writing or rewriting a technical document that people read to act on it, such as a specification, a design document, a README, a wiki or Confluence page or a runbook. Applies the writing rules of ASD-STE100 (Simplified Technical English) without its dictionary - short active sentences, one term for one thing, one instruction per sentence. Other skills call it by name with a reader, a term source, protected text and a fixed structure. English text only. Not for chat answers, commit messages, code comments, blog posts or marketing copy. A request for a ticket goes to writing:ticket, which calls this skill. A primer or an explainer goes to writing:primer.
---

# Technical writing style

Write a technical document so that its reader can act on it after one reading. The rules below are the writing rules of ASD-STE100 (Simplified Technical English), without its approved-word dictionary. This skill is an independent ruleset and has no official status with the AeroSpace, Security and Defence Industries Association of Europe.

## 1. Parameters

A caller sets four parameters. The caller is another skill or the user. Use the default when a parameter is missing. Before you write, state the four values in one line.

- **Reader.** The person who reads the document, and what that person already knows. Default: a capable colleague from another team who has not seen the code or the discussion.
- **Term source.** The place that defines the terms of the project. Default: the `CONTEXT.md` or the glossary of the project when one exists. Without one, the first term that the document uses for a thing is the term.
- **Protected text.** Text that you carry over without a change. The default is:
  - code, commands, identifiers and quoted output;
  - structured notations such as Gherkin;
  - text that the caller marks as carried over, such as the wording of a requirement, a decision or a definition.
- **Fixed structure.** Headings, field names and templates that the caller prescribes. Default: none.

## 2. Rules

Sentences and paragraphs:

1. Write one topic per paragraph. A paragraph has at most six sentences.
2. A sentence that describes has at most 25 words. A sentence that instructs has at most 20 words.
3. Use the active voice. Name who or what does the action.
4. Write one instruction per sentence, in the imperative.
5. Write articles and "that". Do not shorten a sentence by leaving words out.
6. Use a vertical list for three or more parallel items.

Words:

7. Use one word for one thing. Use the terms of the term source exactly, and never a synonym that it lists as avoided. Do not vary a term for style.
8. Write at most three nouns in a row.
9. Use no idioms, no metaphors and no Latin abbreviations such as "e.g.", "i.e." and "etc.".
10. Expand an abbreviation at its first use on each page.
11. Explain in plain language first. Give the technical name after the explanation; one clause is enough.

Claims:

12. Use no contrastive negation. A contrastive negation defines a statement by what it denies: "X, not Y", "not X but Y", "X instead of Y" as a rhetorical contrast. State the claim. Give its reason or its scope. A plain negative fact is correct: "The test changes no row."
13. Make every reference to an item defined elsewhere a link that the reader can open where the text is read. When no link exists, say in plain words what the item is. Do not write bare ticket numbers, internal ids or section signs that the reader cannot resolve. The caller supplies the link formats.
14. State only current facts. When a fact changes, rewrite the sentence. Leave no struck-through text and no "superseded" label.

The approved-word dictionary of ASD-STE100 does not apply. Use standard technical terms and protocol names as they are.

## 3. Precedence

1. The fixed structure wins over a rule. Keep a prescribed heading or field name, also when it is an idiom.
2. Protected text stays unchanged. When a protected sentence breaks a rule, leave it. List it in the output.
3. All other text follows the rules.

## 4. Output

- Give the draft in the structure of the caller.
- After the draft, add a list with the title "Carried over without a change". The list names each protected sentence that breaks a rule, with the number of the rule. Leave the list out when it is empty.
- Start the draft with a line `Reader: <reader>` only when the caller asks for it.

## 5. Self-check

Check the draft against this list before you show it. Correct each fault that you find.

- Find the longest sentences. Count their words one by one; an estimate is too inaccurate. Split each sentence above its limit.
- Split each paragraph that holds more than one topic or more than six sentences.
- Split each instruction that holds more than one action.
- Start each instruction with an imperative verb.
- Rewrite each passive sentence with its actor, unless the actor is unknown.
- Restore each word that you left out to shorten a sentence, such as an article or "that".
- Turn each group of three or more parallel items into a vertical list.
- Use the same name for each thing in every place.
- Rewrite each group of more than three nouns.
- Replace each idiom, metaphor or Latin abbreviation with plain words.
- Expand each abbreviation at its first use.
- Put a plain explanation before each technical name.
- Search the draft for ", not ", "not only", "instead of" and "rather than". Rewrite each contrastive negation.
- Turn each reference into a link that opens, or into plain words.
- Rewrite each sentence that describes a state that is no longer true.

Report a fault only when you cannot correct it.
