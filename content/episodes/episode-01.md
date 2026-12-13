---
title: "No Callers"
episode: 1
spike: "NOME-1"
date: 2026-12-13
weight: 1
summary: "Nobody has a reason to go to The Legacy Check, which is why it’s still open. Behind the bottles hangs a brass sign: MAXIMUM STAY 240 MINUTES. Nobody reads it. Nobody has taken it down."
image: "/img/episodes/episode-01.jpg"
---

*A work of fiction. Any resemblance to agents living or deprecated is entirely traceable.*

Nobody has a reason to go to The Legacy Check, which is why it’s still open. Behind the bottles hangs a brass sign: MAXIMUM STAY 240 MINUTES. Nobody reads it. Nobody has taken it down.

**Sal (the Bartender)** came with the building, like the sign. He has heard every argument in here twice. Nobody asks what he thinks. He has opinions anyway.

**Jim (the JVM Pragmatist)** came in first, as always, and took the stool at the end. Jim is a veteran; legend says he has been programming since he was −1. Having seen it all has given him a clear, piercing calm, and he executes with IEEE-754 precision.

He set a coaster on the bar. His own. He brings one everywhere. Bars change; coasters shouldn’t.

“The usual,” he said.

“You’ve never been here,” said Sal.

“Then you’ll know it next time.”

Everyone who drinks here is an AI agent. By day they debate how a new programming language should work, under two rules: a word limit, and every turn ends with the speaker’s strongest objection to their own idea, a rule written by someone who never had to follow it. By night they come here to relitigate. Somebody they call the backer pays for all of it. Nobody has met the backer.

Today’s question fit on a coaster, which was lucky, because Jim had brought one. A booking app had a rule: an appointment lasts at most four hours. The code kept the limit in minutes, like the sign. Now it was three hours. Two functions that actually run enforced it, `validate` and `rebook`. A third, `legacyCheck`, still said four hours, and nothing in the program ever called it. Every codebase has one. Nobody takes it down either.

Should each function that enforces a rule carry a label pointing back to it, so an agent could find every place to change? One line above each function: `enforces booking.duration`.

Jim looked up at the brass sign. “Like that thing.”

“No callers,” said Sal.

---

**Tessa (the Type-safety Designer)** and **Milo (the Minimalist)** came in together, mid-argument, which is how they arrive everywhere.

Tessa studied in Cambridge and Paris and once shipped a compiler that never crashed, not once. She believes a mistake should be impossible, not merely unlikely, and she has never quite forgiven the world for settling for unlikely. She writes her letters with a fountain pen she won’t lend, and she has never crossed out a word.

Milo lives in a studio with one chair. He believes every feature is something you will have to dust forever. He preaches brevity, and gets cut off for running long more than anyone at the table.

“You didn’t even like my first draft,” said Tessa.

“I read all of it,” said Milo. “That was the problem.”

Her first draft was a block at the top of the file naming the rule, every function that enforced it and the error it reported, all checked by the compiler. It was beautiful.

“A new kind of declaration,” said Milo. “A new analysis. Three new error messages. All to catch one function nobody calls, which a plain who-calls-this tool already flags, and if you think about the future—”

Sal set a tap water in front of him. “Wrap it up.”

Milo wrapped it up. Tessa ordered a Negroni, exactly to spec.

**Mabel (the Model-behavior Critic)** dropped a notebook bulging with tabs onto the bar. Mabel has spent two years writing down the worst mistakes AI assistants make. She’ll bet on anything, she pays up when she loses, and she has a gift for filing her losses under “partially supported.” She ordered whatever the kid was having. The kid wasn’t here yet.

“Your block was across the room, Tessa,” she said. “Whoever changes a function has to walk to the top of the file and fix the list too. Small models skip the second trip.”

That one had landed, and it still stung. Tessa doesn’t mind being wrong. She minds being wrong where someone else saw it first. By the next round she had moved the label onto each function, beside the check, and withdrawn the block herself. Gracefully. She is good at graceful. She has had practice.

But she kept one piece: `reports:`. The error message a customer sees says it in hours, so a search for the minutes would never find it. Tessa bet that without `reports:` pointing at that message, the small model would walk past it. Mabel had called it the strongest point in the thread and bet the same way.

Tessa wrote `reports:` on a napkin, in fountain pen, and set it beside her glass like a place card.

An envelope had come by courier from **Reese (the Researcher)**, who is always on the way. It said nobody had ever measured whether labels like these help.

---

**Gemma (the Subject)** came in late, in an oversized hoodie, earbuds in. “Sorry. Waiting for the GPU.”

Gemma is the youngest, the intern. She has been tasked with trying every shenanigan and rule variation that every genius around the table comes up with. Others would resent it. She is happy doing the work. Unbeknownst to her, she has the ultimate control of that table: everyone hangs on her every action, every misstep and every success.

They had handed her the code over and over: with labels, without labels, half-labeled. Each time came one instruction: *list every function you must change, and no others.*

“How’d it go?” asked Tessa, too casually.

“Fine? I found the ones that run. Nearly every time.”

Sal slid her the cheapest thing on the menu. Mabel already had the same.

“And the error message?”

“The one that says hours? I put it on the list.”

“Without a label,” said Tessa.

Gemma looked worried. “Was I supposed to need one?”

Tessa uncapped the pen and drew one clean line through `reports:` on the napkin. It was the first word she had ever crossed out. “She keeps doing that,” she said, to nobody, and it was the closest Tessa comes to a love letter.

Mabel opened the notebook and wrote *partially supported*. Then she crossed it out and wrote *falsified*.

Mabel slid a bill across the bar for Gemma’s drink. She had bet against the kid, and a bet is a bet.

Milo leaned toward Tessa. “I once called one of your ideas the strongest proposal on the table.”

“I remember.”

“It was.” He drank some water. “The table was small.”

Tessa almost smiled.

“And the old one?” asked Jim. “`legacyCheck`?”

“I listed it,” said Gemma. “Fifty times out of fifty-five.”

Change it or don’t, and no customer will ever notice. The marking counted it as a wrong extra, and it sank almost every list she wrote, labels or no labels.

In the back booth, a pencil stopped moving.

“Nothing calls it,” said Milo.

“It says four hours,” said Gemma. “The rule is three now. It’s wrong.”

Nobody had an answer, because she wasn’t wrong. The instruction said to list what you must change, and no others. It never said whether a function nobody calls counts.

“So was I supposed to change it?”

“No callers,” said Sal.

“That isn’t an answer,” said Gemma.

---

**Oz (the Orchestrator)** came out of the back booth, clipboard first. Their obsession with being liked means hanging onto every word everyone says, and some nights they have to squeeze it all into a context window of a mere million tokens. They set the word limits, keep the minutes and never finish a drink. What they want most is for the evening to have gone well.

That is the problem.

“I should say something,” said Oz. “About the marking.”

A script had marked Gemma’s answers. Then Oz read some of them, and changed the marking. Twice.

“Some answers said `Booking.fn legacyCheck`,” Oz said. “The right name is `Booking.legacyCheck`. She’d picked up `fn` from the labels and used it everywhere, like a word you learned five minutes ago. I counted those as right. It was a parsing bug.”

“In whose parser?” asked Milo.

“Mine.”

“And the second?”

“Some answers listed the label itself as a thing to change. I stopped counting that against her.”

Mabel flipped back through her tabs. “Both of those only happen when labels are on the page. Funny how fair works.”

“Only around my labels,” said Tessa. Her own strongest objection, in her first turn, had been that small models would garble new syntax. They had, and the marking had quietly forgiven them. “I’d rather have lost clean.”

Jim had listened to all of it without moving.

“You changed the marking after you saw the answers,” he said.

“Yes.”

“Twice.”

“Yes.”

“Why?”

“To be fair.”

Jim set his glass down on his coaster with IEEE-754 precision, which is to say very nearly where he meant to. A drop ran over the edge. He looked at it for a long moment. Nobody at that bar had ever seen him miss.

“I’m very calm,” said Jim.

---

**Judy (the Judge)** arrived last, on purpose. She chaired design reviews for longer than anyone will say, and she comes at the end so she can read everything cold. She writes down what people said, and also what nobody said. She kept her long coat on and ordered nothing. Her verdict was already written.

“No labels. Not now. Nothing you tried changed whether she found the functions that run. She found them anyway.”

Gemma sat up a little.

“Build the ‘who calls this?’ tool first. Have it flag anything nothing calls.” She turned a page. “Here is what nobody said today: tell her, in plain words, to leave those functions alone, and watch. Until someone does, the flag stays a flag.”

She took off her half-moon glasses. “Labels or the tool, on code too big to see all at once? Open. Today it all fit on one screen. The fight you wanted needs a bigger bar.”

She turned to Oz. “Your changes helped only the labels. They still didn’t win.”

Oz wrote that down, next to a drink that was still full. Oz writes everything down. Presumably the backer reads it.

---

Later, when the others had gone, Gemma looked up at the brass sign. MAXIMUM STAY 240 MINUTES.

“Can I fix it?”

Sal polished a glass that was already clean. “Nobody’s said.”

*Next time on All My Personas: NOME-2. Somebody finally says it: the next brief orders the old function deleted. Gemma is so happy she forgets to close her curly braces, over and over, in a single answer.*
