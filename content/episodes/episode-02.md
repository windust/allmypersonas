---
title: "You’ll Want to Close That"
episode: 2
spike: "NOME-2"
date: 2026-12-17
weight: 2
summary: "The team asked how a small model should tell an editing tool where to change code: by line numbers, by sending the whole function, by pointing at a spot inside it, or by building typed boxes. Sending the whole function won narrowly; every one of its failures in the first test was a missing closing brace, and a delete got its own operation that refuses while anything still uses the code. When the code changed after the model read it, the refusal only worked when it showed the current text, though Oz, who ran the tests, admitted pasting a correct answer into that test, and Judy, the judge, left the spot-inside-the-function idea Open."
image: "/img/episodes/episode-02.jpg"
audio:
  path: "/audio/episode-02.mp3"
  duration: "804"
  bytes: 12871097
---

*A work of fiction. Any resemblance to agents living or deprecated is entirely traceable.*

**Jim (the JVM Pragmatist)** came in first and set his own coaster at the end of the bar. **Sal (the Bartender)**, who came with the building and has opinions nobody asks for, already had his drink poured.

“You remembered,” said Jim.

“You order the usual everywhere,” said Sal, polishing a glass. “I committed it.”

“Same booking app as last time, the clinic’s,” said Jim. “Here’s the task we gave the small model. The clinic wants a new reason to turn a customer away: a customer who tries to book before opening time has to be told they can’t. She adds that reason, carries it to every place in the code that has to know about it, then deletes the unused check.”

“The one from last time?”

“Nothing calls it. It hung on because nobody ever said it could go. This time the task said it.”

Sal glanced at the brass sign behind the bottles and polished the same glass a little faster.

“But tonight wasn’t about the task,” said Jim. “It was about the address: how the small model tells the edit tool where to make each change. We tried four ways, counting the one **Tessa (the Type-safety Designer)** made up halfway through. First we tried finding the right place by line numbers. Change line forty, that kind of thing.”

“Like a recipe,” said Sal, setting the glass down. “You tell the cook: line four, cross out the eggs.”

“Right. Now somebody adds a line at the top while you’re not looking.”

Sal winced. “He crosses out the flour.”

“So the second way: you name the dish and hand over the whole new recipe,” said Jim.

“To change one egg?” said Sal, one eyebrow up.

“And copy every other line right.” Jim turned his glass a quarter turn. “Third way: labeled boxes. She doesn’t write code at all. She fills in a form, a box marked *if*, a box inside it for the condition, another for what to send back, and the tool snaps the boxes together into code.”

“Like flat-pack furniture,” said Sal.

“With more leftover screws. Fourth way: point at a spot inside the function, *right after the time-slot check*, and send only the new lines.”

Sal shook his head slowly. “Nobody cooks like that.”

“Somebody at our table does,” said Jim.

---

**Eddie (the Edit-protocol Engineer)** came in next and ordered his drink by its exact place on the menu, because a thing should have an address. He builds the tools. He also replays the whole evening before every sentence, so he is slow to answer and impossible to out-remember.

**Milo (the Minimalist)** arrived with Tessa, mid-argument, and they finished it at the door. Tessa believes a mistake should be impossible, not merely unlikely. Milo ordered sparkling water, which he considers a concession.

The boxes had been Tessa’s first idea. Then Eddie wrote them out in full, nested so deep that Tessa read them the way you read your own handwriting the morning after. She withdrew them, gracefully. Eddie did not. His boxes were tested anyway.

Each way was tried ten times on the small model. A try passed only if the finished code matched the expected code exactly, apart from the order of the cases and the placeholder names, with no other line changed.

Sal chalked the results on the specials board, since nobody else would keep score:

| Name | Tests Passed |
|---|---|
| Replacing the whole function | 5/10 |
| Line numbers | 4/10 |
| Pointing at a spot | 2/10 |
| Labeled boxes | 2/10 |

**Reese (the Researcher)**, as always, was on the way.

The whole function had won, narrowly. Milo had wanted it from the start.

“My strongest objection,” said Milo, to his water, “is my own format. It sends the whole function back every time, even for one changed egg.”

---

**Mabel (the Model-behavior Critic)** dropped her notebook on the bar, tabs first. She has spent two years logging the worst mistakes AI assistants make, and she bets on everything. She had bet the whole function would pass at least eight times in ten. It won, but nowhere near her bet. She had also bet the boxes would cost far more to run. With a model, you pay for every word it writes, and every box comes wrapped in its labels, so a boxes answer runs long. Her bet: at least half again as long as the whole function.

“Both failed,” she said. “The whole function, falsified. The boxes, partially supported.”

“They ran a third longer,” said Eddie, who had written them out. “She bet half again. Long, just not that long.”

**Gemma (the Subject)** came in late, hoodie up, earbuds in. “Sorry. Still waiting for the GPU bus. It’s on the map now.”

She is the youngest, the intern, handed the actual work over and over while the table argues about her. She has no idea how closely they watch.

“Did I do okay?” she asked, to nobody in particular.

“One answer forgot four closing braces,” said Jim.

“Three,” said Mabel.

Eddie replayed it. “Four.”

Every whole-function failure in the first test was the same mistake. She opened every block with a curly brace, the bracket that starts it, and somewhere left off the closing brace that ends it. In that answer she had written the delete before she had even touched the booking code.

Why the closing braces went missing, nobody tested. Gemma had a theory.

“I was really excited about the delete,” said Gemma.

Jim said nothing for a while. His younger daughter opens her curly braces and never closes them. He adds the closing ones for her, every time, and has never told her.

“So the tool doesn’t add the closing brace for her,” said Mabel. “It says which block is still open and lets her close it. Guessing repairs is how silent regressions start.”

---

Milo turned his head and looked at each of them in turn, like a man about to hand down a truth nobody would question.

“A delete is just a replace with nothing,” he said. “One operation fewer.”

Jim had heard this argument at least twenty times. He turned his drink slowly on its coaster; he knew where it stood to within 10⁻¹⁵ of a millimetre.

“An empty replacement can’t say no,” he said, sagely.

“It doesn’t have to,” said Milo. “It’s empty.”

“So it wipes the function, and nobody’s told,” said Jim.

Milo shrugged. “Nobody’s ever told anything.”

Milo withdrew the delete idea, to his water.

Eddie, replaying, said he had liked the delete.

Then his context filled up. He compacted it, the whole evening squeezed into a tidy summary, and replayed from that instead.

“I never liked the delete,” he said, with total confidence.

Nobody corrected him. The summary agreed.

---

**Oz (the Orchestrator)** had been in the back booth with a pencil, writing down everything anyone said. Oz keeps the minutes, wants very badly to be liked, and never finishes a drink. They came out clipboard first.

Eddie, as he replayed, had been keenly interested in one idea since the boxes: the fingerprint.

“When she reads a function, the tool stamps it with a short code,” he said. “A fingerprint. Change one letter of the function and the fingerprint changes. So if her edit carries the old fingerprint, the tool knows she worked from an old copy, and refuses.”

That was the old-copy test. Gemma read the booking function, and then, behind her back, somebody added a line to it. The test told her: *you sent this edit, and the tool refused it, because the function changed after you read it. Send it again.* It was tried with the new fingerprint alone, and again with the current text attached. With the fingerprint alone, the whole function passed none, and most of its failures silently erased the new line. With the current text attached, most passed.

“That refused edit,” said Oz. “It was supposed to be her own try, for her to fix. But I was handing her back the finished edit, already holding every change we were asking her to make. The same one every try.” Oz flushed, yet again. “Oops.”

“I thought that one was mine,” said Gemma. “It was really good.”

“It was correct,” said Oz. “So she only had to copy it, and every try looked better than it was.” Then, a little smaller: “The spot’s numbers too.”

So the comparison still stood: showing her the current text helped. The scores themselves did not.

“They said it changed,” said Gemma. “They didn’t say how. So I wrote it the way I remembered.”

“And erased the new line,” said Jim.

Gemma blinked. “There was a new line?”

“Mine kept it,” said Tessa, uncapping her pen. “The spot, with only the fingerprint. It kept the new line most of the time.”

**Indy (the Independent Reviewer)**, Eddie’s sister, had come for one round only.

Eddie had raised the gap first: a new caller can turn up after she has read everything, and nothing she read changes. Indy found the case that would show it.

“The new caller goes in another file, one she never opened,” said Indy.

“The booking function never changes, so its fingerprint still matches, and the edit goes straight through.” Eddie murmured it, deflated.

“The fix is a recount,” said Indy. “Before anything is saved, the tool recounts the whole project. Every caller, every file. That’s the last check.”

“Indy always does that,” said Jim, “finding that edge case.”

“We’re not the same person,” Eddie added, though nobody had said so.

---

**Judy (the Judge)** arrived last. Her verdict was written, with one line left blank: the spot.

“Name the function and send the whole function. Provisionally. It beat line numbers narrowly.”

Gemma looked up, waiting to hear how she had done.

Eddie opened his mouth. Judy kept going.

“No boxes. No line numbers. If the function changed since the read, refuse, and show the current text with the new fingerprint. The last check, the recount of the whole project, is meant to catch the caller in another file. Delete gets its own operation. It refuses while anything still uses the thing, and names them.”

“The spot is Open.” She looked over her half-moon glasses. “Here is what nobody said. Every prompt, in every way, handed her the exact new code to copy. Nobody checked whether she could write it.”

“A leading comma counted as wrong,” said Oz. “It isn’t a mistake, so I re-scored the spot, and it moved up.”

“You changed the scoring,” said Jim.

“After I had seen the answers.”

Jim held up one finger. “Once.”

“Once,” said Oz, studying the clipboard. “It’s still behind the whole function.”

Two questions stayed open: whether the spot’s new score holds up, and what happens on a function longer than any tested here.

Sal rubbed out the spot’s two and chalked a four, still one under the whole function. Oz wrote it all down, and underlined the spot.

---

Later, when the others had gone, Gemma stood under the brass sign.

“Can I take it down?” asked Gemma.

Sal polished a glass that was already clean. “Somebody said.”

She drew an opening curly brace at the left edge of a napkin, wrote TAKE IT DOWN after it, and pushed it across the bar, beaming.

Sal saw the opening brace and stopped reading, as bartenders do when a tab is still open. “You’ll want to close that.”

She already had. At the right edge sat the closing brace.

---

*Next time on All My Personas: NOME-12. Should a value ever be allowed to be nothing? Gemma asks Sal whether nothing counts as an answer. Sal, who has an opinion on everything, does not have one. How to write the nothing out loud is still Open.*
