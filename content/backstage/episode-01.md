---
title: "Backstage: Episode 1, No Callers"
date: 2026-12-13
weight: 1
summary: "What the research behind Episode 1 actually tested and found."
---

*Optional reading. This is not part of the episode. It explains what was tested and what the test showed.*

## 1. The question

A booking app lets a customer book up to 240 minutes. The limit is changing to 180. Every place that enforces the old limit must change. How do you find all of them?

The team asked whether a marked link from the rule to the code would help a small AI model find those places. The change request was "at least 15 and at most 180 minutes."

## 2. The idea tested

A label is a short note that points from a rule to the code that enforces it. The test compared several versions:

- **No label.** The rule is written in plain words only.
- **Comment label.** A note above each enforcing function.
- **Checked label.** A short clause that names the rule. It was meant to be checked by a tool. In this test nothing checked it, because the team's language has no such tool yet.

The test also tried two other designs. One kept the rule in a single type. The other used a trace report written by hand to stand in for traces taken from the tests.

## 3. The test

The small model was Gemma (the Subject), a small AI model that runs locally. Each prompt held the same two short files, about 70 lines in all, so the whole code fit in one prompt. The task was to list every function that must change, and no others.

Each version ran five times. The team scored the lists by script, then read 12 answers by hand.

The code had two live checks. One is reached through another function. The other sits inside a separate function. It also had an old check with the 240 limit, which nothing calls. That is the unused check. In one set of runs, a function that writes the error message text also had to change.

## 4. What Gemma did without labels

Gemma found the functions that must change almost every time. Across all versions, she found every one in 54 of 55 runs. The one miss was a labelled run that skipped the error-message function. Labels did not change this result.

She also found the error-message function in all five runs without labels.

## 5. Where it went wrong

Gemma also listed the unused check, in 50 of 55 runs, in every version.

The score was "exact match." That means the list had to match the right answer exactly. An extra name made an answer wrong, so the unused check pulled the scores down.

Whether it was an error is open. The prompt never said to leave unused code alone, and nobody changed or ran the code to see what the extra name would do. The team called it harmless, which was an opinion, not a test.

## 6. The two bets

Tessa (the Type-safety Designer) made two bets. Both were about what Gemma would miss.

The first bet: if one live site had no link, Gemma would miss it. Tessa predicted that at least 3 of 5 runs would miss the second live check, the one left unlinked. Gemma missed it in zero of five runs. The bet failed.

The second bet was about the error-message function. Tessa predicted that without the `reports:` pointer, at most 1 of 5 runs would list it. A `reports:` pointer names the error a rule can raise; the episode calls it a label on the error message. Gemma listed the function in 5 of 5 runs without the pointer. With a link but no pointer, she listed it in 4 of 5. With the pointer and a simulated compiler list, she listed it in 5 of 5. The bet failed. Tessa withdrew the pointer in the fifth round.

## 7. The scoring changes

After the first read of the answers, the team changed the scoring twice. Oz (the Orchestrator) made both changes.

First, in the checked-link versions, Gemma sometimes added a stray prefix to a name, such as "Booking.fn legacyCheck." The script counted that as a different function. The fix made the script read it as the real name. The team treated this as a reading error in the script, not a change to the rule.

Second, some answers listed the label itself as something to change. The fix moved those into their own column instead of counting them as extra names.

Both problems appeared only in the checked-link versions. So both fixes helped only those versions. Without them, those versions would have scored lower.

## 8. The verdict and what is still open

The judge's verdict is provisional: no label for now. Nothing tried changed whether Gemma found the live sites.

Next, build a read-only "callers" lookup. It shows what calls a function, and whether anything calls it. A warning for code that no entry point uses is proposed, pending another test.

Still open: whether labels or the lookup work better on code too big to fit in one prompt. This test could not answer that, because its code fit whole. Also untested: a plain instruction telling the model to leave the unused check alone.

## 9. What this does not show

- One small model, run five times per version, on one small fixture of about 70 lines, all in view.
- One scoring rule, changed after the answers were read.
- No code was changed and no tests ran. So it does not show that any version makes the change correctly.
- No tool checked the labels.
- The trace report was written by hand, not generated from tests. One prompt wrongly told the model it was generated from tests.
- The run used another machine with the same model and similar settings.

[Back to Episode 1: No Callers](/episodes/episode-01/)
