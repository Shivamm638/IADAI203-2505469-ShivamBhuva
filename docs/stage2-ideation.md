# Stage 2: Ideation and flow sketching

Stage 1 ended with one core problem: students need a gentle, low-effort way to see how their screen habits affect their mood and sleep, and to take breaks at the moments that matter ([Stage 1](stage1-empathize.md)). This stage turns that problem into ideas, a structure and wireframes.

## 1. How Might We questions

| How might we… | Feature it led to |
|---|---|
| …make logging mood take under 10 seconds? | One-tap check-in on Home, emoji slider on the Mood screen |
| …show screen time without making students feel guilty? | Screen-time dashboard with study shown separately and a supportive comparison ("25 min less than your average") |
| …suggest breaks when they will actually help, never mid-focus? | AI Detox Planner that places breaks at the end of study blocks |
| …make noting good things feel like a treat, not homework? | Gratitude journal: three short lines, idea prompts, stickers |
| …reward consistency without punishing a missed day? | Habit tracker with a growing plant, rest days and badges |
| …keep mood and journal data private and safe? | Consent at onboarding, journal stored on the phone, quiet hours |

## 2. SCAMPER

![SCAMPER board](../images/stage2/scamper.png)

| Prompt | Idea | Where it appears |
|---|---|---|
| **Substitute** | Swap app blockers and hard limits for gentle, well-timed suggestions | Planner nudges |
| **Combine** | Put mood logs and screen-time data together so the planner can see how screens affect feelings | AI Detox Planner, Mood weekly pattern |
| **Adapt** | Borrow Forest's growing plant, but it never dies; rest days keep the streak safe | Habit tracker |
| **Modify** | Shrink every action: one tap to log mood, three short lines to journal | Home, Journal |
| **Put to another use** | Use the phone's own Screen Time / Digital Wellbeing data as a mirror for reflection, not a scoreboard | Screen-time dashboard |
| **Eliminate** | Remove guilt messages, red alerts, ads and endless feeds; cap nudges at 3 a day | Whole app (rule R6) |
| **Reverse** | Most apps reward time spent in them; MindPatch rewards time spent away (walks, early nights) | Badges, habits |

## 3. Mind map

![Mind map](../images/stage2/mind-map.png)

## 4. Concept and features

**MindPatch is a calm companion that connects mood, screen habits and study routines, and suggests small, well-timed changes, with no guilt.**

| Feature | What the user does | What they get back |
|---|---|---|
| 1. Mood logging *(compulsory)* | Taps an emoji on Home, or uses the colour-changing emoji slider with optional tags and a note | A weekly mood chart that marks late-night scrolling (🌙) and a personal pattern |
| 2. Screen-time input dashboard *(compulsory)* | Syncs from the phone or types minutes in per category | Total, categories, peak hours (22:00–00:00) and a link to plan a calmer evening |
| 3. AI-generated detox planner *(compulsory)* | Opens today's plan; accepts, swaps or skips each break | A timeline of breaks fitted around study blocks and bedtime, each with "Why?" |
| 4. Gratitude journal *(compulsory)* | Writes up to three good things, picks a sticker | Past entries and a weekly count; the entry stays on the phone |
| 5. Habit tracker with rewards *(compulsory)* | Ticks habits, adds new ones with a weekly goal | A plant that grows with the streak, rest days and badges |
| 6. Daily wellness tips | Reads the tip of the day, does 1-minute box breathing | Short, practical ideas |
| Onboarding and privacy | Chooses goals, personalisation and quiet hours | Control over data from the first screen |
| Gentle notifications | Gets at most 3 nudges a day, with Later / Let's go | Breaks at the right moment, silence at night |

## 5. User flow and navigation

![User flow](../images/stage2/user-flow.png)

```mermaid
flowchart LR
  A["Welcome: goals and privacy choices"] --> B(("Home"))
  B -->|one tap| C["Mood logger"]
  B --> D["Screen-time dashboard"]
  B --> E["AI detox planner"]
  B --> F["Gratitude journal"]
  B --> G["Habit tracker"]
  B --> H["Daily tips and breathing"]
  N["Gentle nudge, max 3 a day"] -->|Let's go| E
  C -->|low mood and 2h+ screen time| E
  D -->|plan a calmer evening| E
  E -->|accept a walk| G
  F -->|save 3 good things| G
  C -->|low mood 3 days in a row| S["Support card: find a helpline"]
  G -->|all habits done| R["Plant grows and badge unlocked"]
```

**Navigation logic.** A bottom tab bar holds the five places students return to daily: **Home, Mood, Planner, Journal, Habits**. Screen time and Tips open from cards on Home and have a back button. Features also link to each other, so the app works as one system: a low mood plus heavy screen time adds a break to the plan, accepting a walk ticks the walk habit, and saving a journal entry ticks the gratitude habit.

## 6. Low-fidelity wireframes

![Low-fidelity wireframes of six core screens](../images/stage2/wireframes.png)

| Screen | How the user inputs data | How they see suggestions or progress |
|---|---|---|
| Mood logger | Emoji slider (1–5), optional tags and note | Big emoji and colour change; weekly bars |
| Screen-time tracker | Sync button, or − / + per category | Total, category bars, peak-hour chart |
| AI detox planner | Accept, swap, skip | Timeline with times, "Why?" explanations |
| Gratitude journal | Three short text lines, prompts, stickers | Past entries, weekly count |
| Habit tracker | Tick circles; "Add a habit" with days per week | Plant stage, streak, badges |
| Daily tips | Start / stop breathing | Breathing circle grows and shrinks; tip list |

## 7. Design decisions

- **Low cognitive load:** one main action per card, short sentences, nothing that needs reading twice.
- **Calm, minimal look:** lavender, white and pastel blue from the [mood board](../images/stage1/mood-board.png); rounded shapes; plenty of white space.
- **Gentle pop-ups:** notifications slide in and leave after 9 seconds, at most 3 a day, never at night.
- **Behaviour design, used carefully:**

| Model | How it shaped MindPatch |
|---|---|
| Fogg Behavior Model (B = MAP) | Tiny actions (high ability) plus prompts at natural pauses |
| CREATE Action Funnel | Timing matters, so breaks come at the end of study blocks, never as interruptions |
| Habit loop (cue → routine → reward) | Evening cue → three good things → the plant grows |
| Nudge theory | A default wind-down time the user can change or skip |
| Positive reinforcement | Badges and streaks for offline actions; no punishment |
| Hooked Model | Used as a warning: no variable rewards, no endless feeds |
| Self-determination theory | Choice (autonomy), visible progress (competence), a warm tone (relatedness) |
