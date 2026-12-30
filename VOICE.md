# Voice

How Marc's blog posts sound. Use it when drafting or editing anything in `_posts` or `_drafts`.

## Sources

Main reference: [Hello RedBeat](https://www.heroku.com/blog/redbeat-celery-beat-scheduler/), a longer story, written for Heroku's blog. It says "we" for the Heroku Connect team, and its headings and product links may be Heroku's rather than Marc's.

Also the posts here from 2011 to 2023, mostly short release notes and how-tos, and what Marc asked for while editing the 2026 drafts.

Don't learn the voice from the text of posts or drafts from 2026 on. Claude co-wrote them.

## In short

An engineer telling another engineer what broke, what they found, and what they built. Plain and calm, modest about the result, with a bit of dry humour.

## Habits

- **Say what it is first.** Release posts open by defining the project, even for the tenth release: "vncdotool is a command line VNC client and library".
- **Give the short version up front.** Hello RedBeat gives the problem, the solution and that it's open source in its first paragraph, then tells the story.
- **Explain the tool before the problem.** One plain sentence is enough: "Celery is an asynchronous task queue that lets us schedule and queue jobs for execution by a background worker process."
- **Start from a real problem.** "For a while, everything was running smoothly, but as we grew, cracks started to appear."
- **Say who it hurt.** Hangs "led to increased pager calls to our on-duty team".
- **Show the reasoning in order.** Symptom, cause, the fix that would only mitigate it, the existing package, then the new one. Each step says why it wasn't enough.
- **Be fair to the alternatives.** Name them, link them, and give the technical reason they didn't fit. django-celery was "a poor fit for this pattern of frequent schedule updates", not bad software.
- **Give the trade-off with the fix.** More time between saves helps, "but this also increases the likelihood that we'd lose data".
- **Let evidence make the claim.** A chart of incidents before, an empty one after, and one line: "After converting to RedBeat, we've had no scheduler-related incidents."
- **Undersell.** RedBeat 1.0 is "less about features and more an acknowledgement that RedBeat is reasonably complete".
- **Warn plainly.** "BREAKING CHANGES, test with your stack before deploying". Say why support was dropped, and what to do if you're stuck on the old version.
- **Thank people by name, generously.** "Huge thanks to @pmhahn for single handedly driving conversion to modern Python3". Credit contributors for what they did, and say whose work a how-to builds on.
- **Allow one moment of feeling.** "We finally have a 1.0 release!" One is enough.
- **End with a light invitation.** "Why not take it for a spin and let us know what you think?"

## Sentences

- Mostly medium length and joined with "but", "so", "because" and "which". A short one lands the point.
- Often opens on a connective: "Out of the box", "After digging into the code", "In the end", "So we decided", "Finally".
- "We" for a team or project, "you" for the reader. "I" is rare, and fine for a personal opinion or work done alone.
- Contractions are normal.
- Everyday phrases over jargon: "moving parts", "pick up the change", "plays nicer with PIL".
- Technical terms stay exact. Explain one if the reader may not know it, then use it freely.
- Paragraphs for stories and reasoning. Bullets for lists of changes, commands for how-tos.
- Canadian spelling: "favourite", "behaviour".

## Humour

At most a touch, usually at the expense of the situation: "sometimes you just can't avoid sleeping", "let them take the machine away and do their black magic", "Now you can get back to work." Leave it out rather than force it.

## By type of post

- **Release:** what the project is, what this release is about, breaking changes, highlights, thanks, link to the changelog. Usually under 20 lines with no headings. Don't repeat the changelog, link to it and to the docs. A big release can run longer and use headings.
- **Story:** summary, background, what went wrong, what we found, what we tried or ruled out, what we built, how it turned out, invitation. Hello RedBeat is the model.
- **Essay:** a story with a point of view. It needs a strong hook, not an announcement, and closes on what's next or whether it still matters.
- **How-to:** the problem and who has it, steps with commands and why each is needed, credits.

In every type, make issue and PR numbers links.

## Avoid

- Anything that sounds like AI wrote it. The rest of this list is mostly that.
- Hype: "game-changing", "powerful", "seamless", "excited to announce".
- A lesson tacked on the end of a release, story or how-to. Stop when it's done.
- Slogans and neat contrasts, "it's not X, it's Y".
- A run of short, dramatic sentences.
- Numbers for show. Use the one that proves the point.
- Copying the typos in the old posts. They aren't part of the voice.
- Inventing feelings, anecdotes or opinions. Leave `TODO [Marc]:` where only he knows.
