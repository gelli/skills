# writing

This plugin offers skills for prose that informs or persuades a reader, and skills for technical documents that a reader acts on.

`technical` serves specifications, pages, tickets and pull request descriptions. `writer` serves newsletters, emails and announcements.

- **blog-post** drafts, outlines and revises technical blog posts on software, architecture and engineering topics.
- **primer** writes a technical primer on a field, technology or system. It gives a short orientation first, then detail section by section, for a competent reader new to the topic. For a system deployed in the current environment it also maps where each part lives and which parts work.
- **writer** writes or rewrites copy (newsletters, landing pages, emails, social posts, announcements, essays) so it sounds conversational and human instead of corporate or generated. It hands technical blog posts to `writing:blog-post`.
- **technical** writes and rewrites technical documents to a fixed set of rules: short sentences, active voice, one term for one thing. The rules derive from ASD-STE100, the Simplified Technical English specification of the AeroSpace, Security and Defence Industries Association of Europe (ASD). The skill is not an official ASD-STE100 product.
- **ticket** drafts and updates tickets with a problem statement, no-gos, rabbit holes and Gherkin acceptance criteria. It checks each ticket against INVEST, splits large ones, and writes the text with `writing:technical`.

## Install

```
/plugin marketplace add gelli/skills
/plugin install writing@gelli-skills
```

Invoke the skills as `/writing:blog-post`, `/writing:primer`, `/writing:writer`, `/writing:technical` and `/writing:ticket`, or let Claude pick them from their descriptions.
