# Stage 5: Testing, reflection and iteration

Testing happened in two rounds:

1. **Iteration 1 (done):** an expert review of the first prototype against Nielsen's 10 usability heuristics, plus an accessibility and ethics check. Five problems were found and fixed.
2. **Iteration 2 (user testing):** usability tests with 2–3 students using the task script and Google Form below. Results and changes are recorded in [section 5](#5-user-testing-results-and-iteration-2).

## 1. Heuristic evaluation of version 1

Each screen of version 1 was reviewed against [Nielsen's 10 usability heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/). Severity uses Nielsen's scale: 1 = cosmetic, 2 = minor, 3 = major, 4 = catastrophe.

| # | Screen | Problem found | Heuristic | Severity | Fix in version 2 |
|---|---|---|---|---|---|
| 1 | Welcome | The **Let's start** button sits below the fold on a normal phone, so new users have to scroll to find how to continue | H4 Consistency and standards (onboarding buttons are normally pinned to the bottom) | 2 | Button pinned to the bottom of the screen, always visible |
| 2 | AI planner | Time labels ("18:00", "Now") overlap the timeline dots and are hard to read | H8 Aesthetic and minimalist design | 2 | Wider time column; dots and line moved |
| 3 | AI planner | Four buttons per suggestion (Accept, Swap, Skip, Why?) wrap onto two lines, so the main action is less clear | H8 Aesthetic and minimalist design | 2 | "ⓘ Why?" became a small link next to the title; the action row fits on one line |
| 4 | AI planner | On low-mood days the support card is so large that the plan itself drops below the fold, exactly when the student most needs a simple plan | H8 Aesthetic and minimalist design; ethics | 2 | Compact support card (one line plus helpline link) that keeps the first suggestion visible |
| 5 | Journal | Four idea prompts stacked on top of each other push **Save** off the screen | H7 Flexibility and efficiency of use | 2 | Prompts in a single sideways-scrolling row; Save moves up |
| 6 | Screen time | "Sync from phone" wraps onto two lines inside the toggle | H4 Consistency and standards | 1 | Shorter labels: "🔄 Sync" and "✏️ Type it in" |

**What already worked:** toasts confirm every action (H1 visibility of system status); plan items can be undone and habits unticked (H3 user control and freedom); an empty journal entry can't be saved (H5 error prevention); every AI suggestion explains itself with "Why?" (H10 help and documentation); mood logging takes one tap (H7 efficiency).

## 2. Iteration 1: before and after

| Before (version 1) | After (version 2) |
|---|---|
| <img src="../images/prototype-v1/01-welcome.png" width="260" alt="Welcome screen before: start button hidden below the fold"> | <img src="../images/prototype/01-welcome.png" width="260" alt="Welcome screen after: start button pinned to the bottom"> |
| Welcome: the start button is cut off at the bottom | Welcome: the start button is always visible |
| <img src="../images/prototype-v1/06-planner.png" width="260" alt="Planner before: large support card and crowded buttons"> | <img src="../images/prototype/06-planner.png" width="260" alt="Planner after: compact support card and one row of buttons"> |
| Planner: large support card, overlapping times, buttons on two lines | Planner: compact support card, clear times, "ⓘ Why?" link, one row of buttons |
| <img src="../images/prototype-v1/07-journal.png" width="260" alt="Journal before: prompts push the save button off screen"> | <img src="../images/prototype/08-journal.png" width="260" alt="Journal after: prompts in one row"> |
| Journal: Save is pushed off the screen | Journal: prompts in one row, Save is visible sooner |
| <img src="../images/prototype-v1/05-screen-time.png" width="260" alt="Screen time before: toggle label wraps"> | <img src="../images/prototype/05-screen-time.png" width="260" alt="Screen time after: short toggle labels"> |
| Screen time: toggle label wraps | Screen time: short labels on one line |

## 3. Accessibility check

| Check | Result |
|---|---|
| Text contrast (WCAG 2.2 AA needs 4.5:1 for normal text) | Body text 13.7:1 · secondary text 6.5:1 on white, 6.0:1 on the background · white on purple buttons 5.5:1 · purple tags 4.8:1 · green tags 4.5:1 · peach warning text 4.9:1 · blue links 4.8:1. All pass. |
| Colour is never the only signal | Mood bars also have emoji and day labels; done habits show a ✓; nudge status is written ("🔔 nudge" / "in-app only") |
| Emoji-only buttons | Every one has a text label for screen readers (for example "Log mood: Low") |
| Touch targets | Main buttons are 50 px tall and mood buttons 54 px; small secondary buttons are 36 px, which passes WCAG 2.2's 24 px minimum but is below Apple's recommended 44 pt, so they're a candidate for the next iteration |
| Keyboard | All controls are real buttons, inputs or links; cards open with Enter or Space; Esc closes the "Add a habit" sheet; focus is always visible |
| Motion and reading load | Short sentences, one main action per card, gentle animations only |

## 4. Ethics check

| Risk | How MindPatch handles it |
|---|---|
| Very personal data (moods, journal) | Journal stays on the phone; personalisation is opt-in at onboarding and can be switched off; no ads; data never sold |
| The app becoming another addictive app (WHO Europe, 2025, p. 12) | At most 3 nudges a day, silent 23:00–07:00, rewards only for offline actions, no endless feeds |
| Guilt and shame | No red alerts or "you wasted…" messages; streaks survive a rest day; the plant pauses instead of dying |
| Over-trusting the AI | Every suggestion says why; it's labelled a prototype; patterns are shown as "a pattern, not proof" |
| A student in real distress | Three low-mood days in a row bring up a helpline link; the welcome screen says MindPatch is not a medical app |
| Fairness | Study screen time is never counted against the user; plans follow each person's own routine |

## 5. User testing (results and Iteration 2)

### 5.1 Test plan

- **Participants:** 2–3 students aged 16–22 (classmates or peers). No names are recorded: participants are P1, P2, P3.
- **Consent (read aloud):** "This is a school project. I'm testing the app, not you. It takes about 10 minutes, you can stop at any time, and I won't record your name or anything personal."
- **Setup:** the prototype link on a laptop or phone. Ask the participant to think aloud. Note task success, time and comments.

### 5.2 Tasks

| # | Task given to the participant | Success means |
|---|---|---|
| T1 | "Log how you're feeling right now." | Mood logged from Home within about 10 seconds |
| T2 | "Your social media time today was actually 1h 30m. Correct it." | Screen time → Type it in → social media set to 1h 30m |
| T3 | "Open today's detox plan. Why was the first break suggested?" | Opens Planner and taps "ⓘ Why?" |
| T4 | "Accept one break and swap another one for something you prefer." | One item accepted, one swapped |
| T5 | "Write two good things about today and save them." | Journal entry saved |
| T6 | "Finish today's habits. Which badge did you unlock?" | All habits ticked; names the 7-day streak badge |
| T7 | "Do the breathing exercise for a few seconds." | Tips → Start breathing |

### 5.3 Feedback form (Google Forms)

After each task: **"How easy was this task?"** (1 = very hard, 7 = very easy).

After all tasks, answers from 1 (strongly disagree) to 5 (strongly agree):

1. MindPatch's suggestions felt supportive, not judgemental.
2. I understood why the planner suggested each break.
3. The app felt calm and easy to read.
4. I would trust MindPatch with my mood and journal entries.
5. I would use MindPatch for a week.

Open questions:

6. Which feature was most useful to you, and why?
7. What was confusing or annoying?
8. Did anything make you feel guilty or pressured?
9. What one thing would you change?

### 5.4 Results

*Fill in after testing.*

| Participant | T1 | T2 | T3 | T4 | T5 | T6 | T7 | Average ease (1–7) | Key comment |
|---|---|---|---|---|---|---|---|---|---|
| P1 | | | | | | | | | |
| P2 | | | | | | | | | |
| P3 | | | | | | | | | |

Mark each task ✓ (done alone), ~ (needed a hint) or ✗ (not done).

### 5.5 Iteration 2

*Fill in after testing: at least two changes, each backed by what participants did or said.*

| Finding (what happened) | Evidence | Change made | Before | After |
|---|---|---|---|---|
| | e.g. 2 of 3 participants… | | screenshot | screenshot |
| | | | | |

## 6. Reflection

- **What worked:** the one-tap mood check-in and the "Why?" explanations make the AI feel understandable instead of bossy, and the calm palette matches the mood board. Building the planner as real rules (not just pictures) made it possible to test how suggestions change with mood, time of day and history.
- **What failed in version 1:** too much stacked on small screens. Several important actions (start, save, the plan itself) were pushed below the fold. Iteration 1 fixed this with pinned buttons, compact cards and single-row controls.
- **What I'd do next:** enlarge the 36 px secondary buttons to 44 px, test with real screen-time data instead of simulated data, and run a longer study to see whether personalised wind-down times actually reduce late-night scrolling.
