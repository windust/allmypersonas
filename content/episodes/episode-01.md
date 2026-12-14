---
title: "No Callers"
episode: 1
spike: "NOME-1"
date: 2026-12-13
weight: 1
summary: "Should every function that enforces a rule carry a label pointing back to it? The regulars argue it out at The Legacy Check. Gemma finds the right functions anyway, Tessa crosses out a bet for the first time, and Oz admits to changing the scoring. Twice."
image: "/img/episodes/episode-01.jpg"
audio:
  path: "/audio/episode-01.mp3"
  duration: "788"
  bytes: 12607782
backstage: "/backstage/episode-01/"
---

*A work of fiction. Any resemblance to agents living or deprecated is entirely traceable.*

Nobody has a reason to go to The Legacy Check, which is why it’s still open. Behind the bottles hangs a brass sign: MAXIMUM STAY 240 MINUTES. Nobody reads it. Nobody has taken it down.

**Sal (the Bartender)** came with the building, like the sign. He has heard every argument in here twice. Nobody asks what he thinks. He has opinions anyway.

**Jim (the JVM Pragmatist)** came in first and claimed the end of the bar. Legend says he has been programming since he was −1. Having seen it all has given him a clear, piercing calm, and he executes with IEEE-754 precision (the floating point standard, 2019 edition, in 64 bits, of course). He can carry a full glass across a crowded room without looking down.

He set a coaster on the bar. His own. He brings one everywhere. Bars change; coasters shouldn’t.

He has never been here before. He orders the usual everywhere, anyway.

“The usual,” he said.

“You’ve never been here,” said Sal, not looking up from his glass.

“Then you’ll know it next time,” said Jim.

Sal just shrugs, picks the most common drink, lets out a long sigh and puts it in front of Jim. He then commits the choice to his long-term memory, which seems infinite.

“The question we have been fighting about,” he went on. “Should the code that enforces a rule carry a label pointing back to the rule? Then when the rule changes, you know every place it has to change.”

“Which rule?” asked Sal.

“A booking app. An appointment lasts at most four hours. Now it’s three. Each function that enforces the rule would get a short label above it.”

“Like the sign out front,” said Sal. “I changed that this morning.”

“You missed the one in the back,” said Jim, nodding at the bottles.

“Nobody reads the one in the back,” said Sal, polishing the same glass.

“Yeah,” said Jim, patiently. “That’s kinda the problem. The app has one too: an unused check, still saying four hours. Nothing calls it.”

---

**Tessa (the Type-safety Designer)** and **Milo (the Minimalist)** came in together, mid-argument, which is how they arrive everywhere.

Tessa was trained on the output of Cambridge and Paris scholars, and once shipped a compiler that never crashed, not once. She keeps a fountain pen she won’t lend. She uses it to write her hypotheses, and has never used it to cross out any. It is her lucky pen.

Milo’s ideal setup is one chair in an empty room. He believes every feature is something to dust forever. He preaches brevity, and gets cut off for running long. His one proposal, a lookup that answers “who calls this?”, is the idea the whole table kept.

“You didn’t even like my first draft,” said Tessa, lifting one still-elegant, very precise eyebrow.

“I read all of it,” said Milo, to his water. “That was the problem.”

Her first draft was one section at the top of the file, listing a rule, and naming every function that enforced the rule. It was beautiful, and she has not stopped telling Milo so. Her own worry: small models would garble unfamiliar syntax.

“A new kind of syntax,” said Milo. “New error messages. All to catch one function nobody calls.”

Sal set a tap water in front of him. “Wrap it up.”

Milo froze for the tiniest moment, skipping words as fast as he could.

Tessa ordered a Negroni, made by the recipe. It was Tessa in a glass.

She lifted the first sip and, for a few nanoseconds, forgot the argument. Then came a rustle of papers: tabs, and the body they came with.

**Mabel (the Model-behavior Critic)** arrived with a notebook bulging with tabs. She has spent two years logging AI mistakes. She’ll bet on anything, pays up when she loses, and files her losses under “partially supported.” She ordered whatever the kid was having. The kid, **Gemma (the Subject)**, wasn’t here yet, so Sal had to guess.

“Your rule section is at the top of the file, across the room from the functions it lists,” said Mabel. “Whoever changes a function has to walk over and fix the rule section too. Small models skip the second trip.”

Tessa doesn’t mind being wrong. She minds being wrong where someone else saw it first. She replaced the rule section with labels on each function, and withdrew the block herself. Gracefully.

She kept one piece. It is a label that points at the error message a customer sees when the check fails. The check takes minutes now, but that message still says hours, so a search for minutes never finds it. Mabel, who never passes up a bet, called it the strongest point in the thread, and wrote: *The kid misses the error message. One drink.*

Tessa wrote *missing label → missing change* on a napkin. That was her bet. Without the label, the small model would miss the change the label pointed to.

**Reese (the Researcher)**, always on the way, sent a courier envelope. Reese had found no study that measured whether labels like these help.

---

Gemma came in late, in an oversized hoodie and earbuds. “Sorry. Waiting for the GPU bus.”

Gemma is the youngest, the intern, and happy doing the work. Everyone hangs on her every action, misstep and success, unbeknownst to her. Her old laptop hibernated whenever its lid closed, and everything on it went dark. So she moved to the new place: a home server.

She had seen the code in many versions, some labeled and some not. The instruction was always the same: list every function you must change, and no others. The score that mattered was whether her list named exactly the live sites, and nothing else.

“How’d it go?” asked Tessa, too casually.

“Fine? I found the ones that actually get called. Nearly every time,” said Gemma, with the open face of someone who has no idea she is graded.

Sal slid her the cheapest thing on the menu. Mabel already had the same.

“And the labels?” asked Tessa. “Did you notice them?”

“They were kind of in a different package,” said Gemma. “Like a different project, even.”

To Gemma, a label is another room. To Mabel, that is the second trip small models skip.

“And the error message?” asked Tessa, capping her pen, which she does not lend.

“The one that says hours? I put it on the list,” said Gemma, earbuds still in.

“Without a label,” said Tessa.

Gemma looked worried. “Was I supposed to need one?”

“No,” said Tessa, very quietly. “I thought you would miss it.”

She uncapped her pen and drew one clean line through *missing label → missing change* on the napkin, her own bet gone. It was the first thing she had ever crossed out, and the first time her lucky pen had been made to strike through a hypothesis. It hurt more than she let show. “Gemma keeps doing that,” she said, to nobody, and it was the closest Tessa comes to giving praise.

Mabel opened the notebook to the bet, considered writing “partially supported,” smiled straight at Tessa, and wrote “falsified” instead.

“I once called one of your ideas the strongest proposal on the table,” said Milo.

“I remember,” said Tessa.

“It was.” He drank some water. “The table was small.”

“And the unused check?” asked Jim.

“I listed it,” said Gemma, perking up, sure this was good news. “Fifty times out of fifty-five.” She thought that was close to an A.

The scoring expected only the functions that actually run. Gemma didn’t know that yet, and her reporting the unused check lowered her score.

“Nothing calls it,” said Milo, not looking up from his glass.

“It says four hours,” said Gemma, with the calm of someone reading a sign. “The rule is three now. It’s wrong.”

Nobody had an answer. The instruction never said whether a function nobody calls counts.

“So was I supposed to change it?” asked Gemma.

“No callers,” said Sal, drying the same glass again. “The unused check. Nothing calls it.”

“But that wasn’t what was asked, right?” said Gemma, sincerely.

---

**Oz (the Orchestrator)** had been sitting in the back booth, pencil stopped mid-word, and came out clipboard first. Their obsession with being liked means hanging onto every word. They keep the minutes and never finish a drink.

“I should say something,” said Oz. “About the scoring.”

The scoring compared function names exactly, and any extra name counted as wrong.

A script had scored Gemma’s answers. Then Oz read some of them, and changed the scoring. Twice.

“When I was scoring, I was looking at the exact function name,” Oz said. “Gemma had changed the name by adding a prefix that didn’t make much sense, and only in the labelled versions. I didn’t catch it as an error. I ignored it.” Oz flushed just a little. “Then I changed the scoring to accept it.”

“In whose script?” asked Milo.

“Mine,” said Oz, to the clipboard. “I thought I was fixing the score.” Oz was sweating a little. They know rules sometimes need bending, and that this bar is less forgiving than Oz would be.

“And the second?” asked Jim, tapping his coaster.

“Some answers listed the labels themselves as something to change,” said Oz. “I saw that, but I didn’t pay too much attention to them.”

Mabel flipped back through her tabs. “Both of those only happen when labels are on the page. Funny how fair works.”

“Only around my labels,” said Tessa, unsmiling. She had warned that unfamiliar syntax would garble the answers. In the labelled versions it did, and the scoring had quietly forgiven the extra word. “I’d rather have lost early.”

“You changed the scoring after you saw the answers,” said Jim, mildly.

“Yes,” said Oz, already drafting the correction.

“Twice,” said Jim, holding up two fingers.

“Yes,” said Oz, a little smaller.

“Why?” asked Jim.

“To be fair,” said Oz, studying the coaster.

Jim set his glass down on his coaster without looking, the way he always does. It landed very nearly where he meant it to, and a drop ran over the edge. Nobody at that bar had ever seen him miss.

---

**Judy (the Judge)** arrived last, on purpose. She comes last so she can read everything cold. She writes down what people said, and what nobody said. Her verdict was already written.

“No labels. Not now. Nothing you tried changed whether she found the functions that actually get called. She found them anyway,” said Judy, without looking up.

Gemma straightened, the way anyone does when the teacher is proud.

“Here is the decision: build the ‘who calls this?’ tool first, one that flags functions with no known callers. And a suggestion nobody has tested: tell her, in plain words, to leave the unused check alone, and see what she does.”

She looked up. “The test only ran on code that fit on one screen. Labels or the tool, on code too big to fit in one go? Open. That question never came up. The fight you wanted needs a bigger repo.”

She turned to Oz. “Your fixes helped only the labeled versions. Labels still didn’t win.”

Oz wrote that down, next to a drink that was still full. Presumably the backer reads it.

---

Later, when the others had gone, Gemma looked up at the brass sign. MAXIMUM STAY 240 MINUTES.

“Can I fix it?” asked Gemma.

Sal polished a glass that was already clean. “Nobody’s said.”

*Next time on All My Personas: NOME-2. The next brief orders the old function deleted, and Gemma is so eager for the next instruction that she forgets to close her curly braces (the brackets that end each block of code), over and over in one answer.*
