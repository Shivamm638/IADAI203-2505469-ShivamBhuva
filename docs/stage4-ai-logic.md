# Stage 4: AI logic and adaptive features

MindPatch's AI Detox Planner suggests digital detox breaks based on a student's **mood**, **screen use** and **schedule**, and it adapts once it has a few days of logs. For this prototype, the AI is simulated with transparent rules: no machine-learning model is trained. The same rules really run inside the [interactive prototype](../prototype/index.html), so every suggestion it shows can be traced back to a rule below.

## 1. Inputs

| Input | How it is collected | Example |
|---|---|---|
| Mood score (1–5) | One tap on Home, or the emoji slider on the Mood screen | 2 = Low |
| Screen time by category | Synced from the phone (Digital Wellbeing / Screen Time) or typed in | Study 1h 50m, social 1h 20m, videos 40m, games 22m |
| Time of day | Phone clock | 16:51 |
| Routine | Study blocks and bedtime set by the user | Study 16:00–16:50, 17:00–18:00, 19:30–21:00; bed 23:30 |
| History (5+ days) | Daily logs: mood, minutes of scrolling after 22:00, accepted and skipped breaks | Scrolling after 22:00 on 3 of 5 nights |
| Feedback | Accept, swap or skip on each suggestion | Breathing skipped, walk chosen instead |

Study time is shown, but the planner never nudges about it: only social media, videos and games count as "fun" screen time.

## 2. Decision rules

| Rule | If… | Then… | Why (research) |
|---|---|---|---|
| **R1** | Mood is below 3 **and** screen time is over 2 hours, outside quiet hours | Suggest a 20-minute offline break now | The brief's example rule; low mood can drive more scrolling (WHO Europe, 2025, p. 5) |
| **R2** | A study block ends later today | Plan a short break at the end of each block, never in the middle of focus | Prompts work at the right time and place (Syuma, 2025); screen time is linked to academic stress (Nakshine et al., 2022) |
| **R3** | Always, before bedtime | Wind-down: phone on charge outside the room. Standard time: 30 minutes before bed. **Personalised** (5+ days of history): the earlier of bedtime − 30 min and the time late scrolling starts + 30 min | Poor sleep is linked to night-time and pre-bedtime use (WHO Europe, 2025, p. 7); 86% of teens sleep with their phone nearby (Nakshine et al., 2022) |
| **R4** | Mood is 2 or lower for 3 days in a row | Show a support card with a helpline link and keep only one break in the plan | Point young people to support (WHO Europe, 2025, p. 16); suggest, never diagnose |
| **R5** | Mood is 4 or higher | Keep the plan light: one break plus the wind-down | Moderate use can be fine (WHO Europe, 2025, p. 6); avoid unnecessary nudges |
| **R6** | Always | Rank suggestions by importance (R1, then R3, then R2) and send **at most 3 nudges a day**, never in quiet hours (23:00–07:00) or during focus | Attention-grabbing notifications cause distraction and anxiety (WHO Europe, 2025, p. 12); calm technology (Case, n.d.) |

## 3. Flowchart

![AI planner flowchart](../images/stage4/ai-flowchart.png)

<details><summary>Same flowchart as Mermaid code (GitHub draws it)</summary>

```mermaid
flowchart TD
  IN["Inputs: mood, screen time by category, time of day, study blocks, bedtime, past logs"] --> Q{"Quiet hours?"}
  Q -->|"yes: 23:00 to 07:00"| QW["No nudges. Wind-down shown in the app only"]
  Q -->|no| R1{"R1: mood below 3 and 2h+ screen?"}
  R1 -->|yes| A1["Suggest a 20-minute offline break now"]
  R1 -->|no| R2
  A1 --> R2{"R2: study block ending later?"}
  R2 -->|yes| A2["Short break at each block end, never mid-focus"]
  R2 -->|no| R3
  A2 --> R3{"R3: 5+ days of logs?"}
  R3 -->|yes| L["Learned wind-down: earlier of bedtime minus 30 min or late-scrolling start plus 30 min"]
  R3 -->|no| D["Standard wind-down 30 min before bedtime"]
  L --> R4{"R4: low mood 3 days running?"}
  D --> R4
  R4 -->|yes| S["Support card with helpline; keep one break"]
  R4 -->|no| R5{"R5: mood 4 or more?"}
  R5 -->|yes| LT["Light plan: one break plus wind-down"]
  R5 -->|no| R6
  S --> R6["R6: rank by importance, max 3 nudges a day"]
  LT --> R6
  QW --> OUT
  R6 --> OUT["Today's plan, each step with a Why? explanation"]
  OUT --> FB["User accepts, swaps or skips"]
  FB --> LOG[("Logs: mood, screen time, accepted breaks")]
  LOG -->|next day| R3
```
</details>

## 4. Pseudocode

```text
function buildPlan(now, mood, screen, studyBlocks, bedtime, history, personalised):
    plan = []
    total = sum(screen)                              # minutes today
    if mood < 3 and total > 120 and not quietHours(now):
        plan.add(now, "20-minute offline break", why = "mood {mood}/5 and {total} min of screen time")    # R1
    for block in studyBlocks where block.end is later today:
        plan.add(block.end, preferredBreak(history), why = "a natural pause after studying")              # R2
    windDown = bedtime - 30
    if personalised and days(history) >= 5:
        lateStart = learnLateScrollingStart(history)  # e.g. 22:00 if average scrolling after 22:00 >= 45 min
        if lateStart: windDown = min(bedtime - 30, lateStart + 30)
    plan.add(windDown, "Wind-down: phone on charge outside your room")                                    # R3
    if mood <= 2 on each of the last 3 days:
        showSupportCard(); keep only the first break                                                     # R4
    else if mood >= 4:
        keep only the first break                                                                         # R5
    give "nudge" to the 3 most important items that are not in quiet hours; the rest stay in-app          # R6
    return plan sorted by time, each item with its "why"
```

## 5. Adaptive learning (after 5 days)

From day 6, MindPatch personalises the plan using the user's own logs:

1. **When late scrolling starts.** If the average scrolling after 22:00 over the logged days is 45 minutes or more, the planner treats 22:00 as the usual start and moves the wind-down from 23:00 to **22:30**.
2. **Which breaks the user actually takes.** Break types that are accepted (or swapped to) move to the front; ones that are always skipped move to the back. In the simulation, walks were chosen 3 times by swapping and breathing was skipped every time it was offered (0 of 5), so walks come first from day 6.
3. **How mood follows late nights.** The Mood screen shows the user's own pattern, for example "after late-night scrolling, your next-day mood was low 3 of 3 times; after earlier nights: 1 of 2", labelled *a pattern, not proof*.

The user stays in control: personalisation can be switched off at onboarding or on the planner screen, and the planner then falls back to the standard plan without using history. The README shows the planner on day 1 (standard plan, still learning) next to the personalised plan.

### Simulated behaviour log

[`data/behaviour-log-simulation.csv`](../data/behaviour-log-simulation.csv) holds 14 days of **simulated** logs for the persona Maya (open it in Google Sheets). Days 1–6 match the history used in the prototype, and day 7 is the prototype's "today" (4h 12m of screen time).

| | Days 1–5 (learning, standard plan) | Days 10–14 (personalised) |
|---|---|---|
| Wind-down time suggested | 23:00 | 22:30 |
| Average scrolling after 22:00 | 53 min | 25 min |
| Average mood | 2.6 / 5 | 3.8 / 5 |
| Wind-down followed | 2 of 5 nights | 5 of 5 nights |

These numbers are invented to show how the learning loop is meant to work. They are **not** evidence that the app works; that would need a real study (see [Stage 5](stage5-testing.md)).

## 6. Contextual nudges

| Context | Nudge text | Rule |
|---|---|---|
| A study block just ended | "Your study block just ended. Next: 10-minute walk 🚶" | R2 |
| Low mood and 2h+ of screen time | "Low mood and lots of screen time today. A 20-minute offline break could help 🌿" | R1 |
| Wind-down time | "Time to wind down. Put your phone on charge outside your room 🌙" | R3 |
| After 23:00 | No notification. The wind-down shows in the app only | R6 |

Every nudge has **Later** and **Let's go**, and no nudge ever uses guilt ("You wasted 3 hours" is banned by the [tone of voice](../images/stage1/mood-board.png)).

## 7. Future integrations

| Integration | What it would add | Safeguard |
|---|---|---|
| Sentiment analysis of journal entries | Notice a downward trend in mood words and offer support earlier | Opt-in only, processed on the phone, never stored as a "diagnosis" |
| Wearables (sleep, heart rate) | Better wind-down timing from real sleep data; spot stressful days | Opt-in per data type; raw data stays on the device |
| Calendar sync | Plan around exams and timetables automatically instead of typed-in study blocks | Read-only access to selected calendars |
| Phone screen-time APIs (Android usage stats, Apple Screen Time) | Accurate, automatic category data, since people misjudge their own screen time (Odgers & Jensen, 2020) | Category totals only, no app content |
| A trained model | Replace fixed thresholds (45 min, mood below 3) with thresholds learned per user | Keep the "Why?" explanation for every suggestion |

## 8. Responsible AI checklist

- **Transparent:** every suggestion has a "Why?" and the planner lists the rules it used ("How this plan was made").
- **In the user's control:** accept, swap, skip, undo; personalisation can be turned off.
- **Not addictive:** nudges are capped, rewards go to offline actions, and nothing rewards time spent in the app (WHO Europe, 2025, p. 12).
- **Not a doctor:** the planner never diagnoses; persistent low mood leads to a helpline link.
- **Private:** journal text never leaves the phone; only the minimum data is used.
- **Fair:** routines differ (online classes, part-time jobs, shared rooms), so study time is never treated as bad and the plan follows each user's own schedule.
