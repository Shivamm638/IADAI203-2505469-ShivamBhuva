# 🌱 MindPatch: AI-assisted digital detox and wellness planner

> A calm companion that helps students balance screen time, mood and study, with small, well-timed suggestions and no guilt.

**▶ Interactive prototype:** [open MindPatch](https://shivamm638.github.io/IADAI203-2505469-ShivamBhuva/prototype/) · **Course:** Critical and Creative Thinking (CRS: Artificial Intelligence)

| | |
|---|---|
| **Student** | Shivam Bhuva |
| **School** | Udgam School for Children |
| **Scenario** | Scenario 2: MindPatch, a digital detox and wellness planner |

<p align="center">
  <img src="images/prototype/02-home.png" width="24%" alt="Home screen">
  <img src="images/prototype/04-mood.png" width="24%" alt="Mood logger">
  <img src="images/prototype/06-planner.png" width="24%" alt="AI detox planner">
  <img src="images/prototype/09-habits.png" width="24%" alt="Habit tracker">
</p>

## Contents

1. [Overview](#1-overview)
2. [Stage 1: Research and problem](#2-stage-1-research-and-problem)
3. [Stage 2: Ideation and wireframes](#3-stage-2-ideation-and-wireframes)
4. [Stage 3: The prototype](#4-stage-3-the-prototype)
5. [Stage 4: AI logic](#5-stage-4-ai-logic)
6. [Stage 5: Testing and iteration](#6-stage-5-testing-and-iteration)
7. [Ethics, privacy and accessibility](#7-ethics-privacy-and-accessibility)
8. [Impact and next steps](#8-impact-and-next-steps)
9. [Running the prototype and repository structure](#9-running-the-prototype-and-repository-structure)
10. [References](#10-references)

## 1. Overview

**The problem.** Students spend 7+ hours a day on screens, often late at night and often to escape stress. Most existing tools either block apps (which feels like punishment) or ignore emotions entirely. Research shows that *when*, *why* and *what kind* of screen use matters more than the total minutes ([Stage 1](docs/stage1-empathize.md)).

**The solution.** MindPatch links a student's mood, screen time and study routine. A rule-based AI planner suggests short offline breaks at natural pauses and a personalised wind-down before bed, and it explains every suggestion. Gratitude journaling and a habit tracker with a growing plant build healthier routines, without guilt, ads or endless feeds.

**Target users.** Students aged 16–22, represented by two personas: Maya (17, exam stress, late-night scrolling) and Arjun (20, online classes, gaming).

**The five compulsory features**, all working in the prototype:

| Feature | In MindPatch |
|---|---|
| Mood logging | One-tap check-in on Home; emoji slider with colour cues, tags and a note; weekly mood chart |
| Screen-time input dashboard | Sync from the phone or type in minutes per category; peak-hour chart |
| AI-generated detox planner | Breaks fitted around study blocks and bedtime, based on mood, screen use and schedule, each with "Why?" |
| Gratitude journal | Three good things, idea prompts, stickers; stays on the phone |
| Habit tracker with rewards | Streaks shown as a growing plant, rest days, goals per week, badges |

Plus daily wellness tips with 1-minute box breathing, an onboarding screen with privacy choices, and gentle notifications.

## 2. Stage 1: Research and problem

📄 Full research: [docs/stage1-empathize.md](docs/stage1-empathize.md)

**Main research findings**

- **Students are always connected.** 95% of US teens have a mobile device, and older teens spend 6.67 hours a day on screens outside school (Odgers & Jensen, 2020).
- **Night is the problem time.** 86% of teens sleep with their phone nearby (Nakshine et al., 2022), and poor sleep is linked to night-time and pre-bedtime use rather than the type of use (WHO Europe, 2025).
- **Minutes alone don't explain how students feel.** Across 350,000+ teens, technology use explained only 0.4% of the differences in well-being (Orben & Przybylski, 2019, cited in Odgers & Jensen, 2020). WHO Europe's review of 226 studies concludes that the effect depends on how, why and how much young people use technology.
- **Low mood can drive scrolling.** People may scroll to feel better, so a better mood-lifter at that moment matters (WHO Europe, 2025).
- **Streaks and notifications can backfire.** Streaks, rewards and reminders can create a cycle that is hard to break, so MindPatch's own rewards must be gentle and capped (WHO Europe, 2025).
- **People misjudge their own screen time** (self-report vs measured correlation about r = .20), so MindPatch syncs real data instead of relying on guesses (Odgers & Jensen, 2020).

**Competitor analysis.** Headspace offers calm content but ignores screen habits; Forest's growing tree is motivating, but the tree dies when you leave the app, which builds guilt; Reflectly offers guided, AI-assisted journaling but says little publicly about how journal data is handled. MindPatch combines their strengths and links mood to real screen-time data.

**Problem statement.** Students like Maya need a gentle, low-effort way to see how their screen habits affect their mood and sleep, and to take breaks at the moments that matter, because blockers make them feel punished, journaling feels like homework, and *when* and *why* they use their phone matters more than their total minutes.

<p align="center">
  <img src="images/stage1/persona-maya.png" width="49%" alt="Persona: Maya">
  <img src="images/stage1/persona-arjun.png" width="49%" alt="Persona: Arjun">
  <img src="images/stage1/empathy-map-maya.png" width="49%" alt="Empathy map">
  <img src="images/stage1/mood-board.png" width="49%" alt="Mood board">
</p>
<p align="center"><img src="images/stage1/journey-map-maya.png" width="85%" alt="Emotional journey map"></p>

## 3. Stage 2: Ideation and wireframes

📄 Full ideation: [docs/stage2-ideation.md](docs/stage2-ideation.md)

SCAMPER turned the problem into concrete ideas: *substitute* blockers with well-timed nudges, *combine* mood and screen-time data, *adapt* Forest's plant so it never dies, *eliminate* guilt and endless feeds, and *reverse* the usual model by rewarding time spent away from the app.

<p align="center">
  <img src="images/stage2/scamper.png" width="49%" alt="SCAMPER board">
  <img src="images/stage2/mind-map.png" width="49%" alt="Mind map">
</p>
<p align="center"><img src="images/stage2/wireframes.png" width="95%" alt="Low-fidelity wireframes of six core screens"></p>

**User flow.** Five tabs (Home, Mood, Planner, Journal, Habits); Screen time and Tips open from Home. Features feed each other: low mood plus heavy screen time adds a break to the plan, accepting a walk ticks the walk habit, and saving a journal entry ticks the gratitude habit.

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

## 4. Stage 3: The prototype

**Open it:** [live prototype](https://shivamm638.github.io/IADAI203-2505469-ShivamBhuva/prototype/), or download this repository and open `prototype/index.html` in any browser. On a computer, a side panel lists things to try and offers demo controls (time of day, and *AI learning: Day 1 / Day 7*). On a phone, the app fills the screen.

It is a high-fidelity, clickable prototype built with HTML, CSS and JavaScript, so the logic really works: logging a low mood changes the AI plan, accepting a walk ticks a habit, and finishing all habits grows the plant and unlocks a badge.

| | | | |
|:-:|:-:|:-:|:-:|
| <img src="images/prototype/01-welcome.png" width="200" alt="Welcome"> | <img src="images/prototype/02-home.png" width="200" alt="Home"> | <img src="images/prototype/03-home-nudge.png" width="200" alt="Notification"> | <img src="images/prototype/04-mood.png" width="200" alt="Mood"> |
| **Welcome:** goals and privacy choices | **Home:** one-tap check-in and today at a glance | **Nudge:** a gentle notification after a study block | **Mood logger:** emoji slider and colour cues |
| <img src="images/prototype/05-screen-time.png" width="200" alt="Screen time"> | <img src="images/prototype/06-planner.png" width="200" alt="AI planner"> | <img src="images/prototype/07-planner-how.png" width="200" alt="How the plan was made"> | <img src="images/prototype/08-journal.png" width="200" alt="Journal"> |
| **Screen time:** sync or type in, by category | **AI planner:** breaks with "Why?" | **Transparency:** what it learned and which rules fired | **Gratitude journal:** three good things |
| <img src="images/prototype/09-habits.png" width="200" alt="Habits"> | <img src="images/prototype/10-add-habit.png" width="200" alt="Add a habit"> | <img src="images/prototype/11-tips.png" width="200" alt="Tips"> | <img src="images/prototype/12-planner-day1.png" width="200" alt="Planner on day 1"> |
| **Habits:** plant, rest days, badges | **Goal setting:** add a habit, days per week | **Daily tips:** 1-minute box breathing | **Day 1:** standard plan while the AI is still learning |

**Design system.** Lavender `#B9A7F0`, deep lavender `#6B55CC` for actions, mist blue `#A9CDF2`, mint `#BFE6D6` for progress, peach `#F7D4C4` for encouragement, cloud `#F8F6FF` background; Nunito for type. The tone of voice is kind and never guilt-based ("Want to take a short walk?", never "You wasted 3 hours"). See the mood board above.

**Figma.** Screen exports for the Figma version are in [`images/figma/`](images/figma/), with a [step-by-step guide](docs/figma-guide.md).

## 5. Stage 4: AI logic

📄 Full AI logic, pseudocode and simulation: [docs/stage4-ai-logic.md](docs/stage4-ai-logic.md)

The planner takes **mood (1–5), screen time by category, time of day, study blocks, bedtime and past logs**, and applies six transparent rules:

| Rule | If… | Then… |
|---|---|---|
| R1 | Mood below 3 and more than 2 hours of screen time | Suggest a 20-minute offline break now |
| R2 | A study block ends later today | Plan a short break at that pause, never mid-focus |
| R3 | Before bedtime | Wind-down 30 min before bed, or earlier once the AI learns when late scrolling starts |
| R4 | Mood 2 or lower 3 days in a row | Show a helpline link and keep the plan gentle |
| R5 | Mood 4 or higher | Keep the plan light |
| R6 | Always | At most 3 nudges a day; never in quiet hours (23:00–07:00) or during focus |

<p align="center"><img src="images/stage4/ai-flowchart.png" width="90%" alt="AI planner flowchart"></p>

**Learning over time.** After 5 days of logs, the planner learns when late scrolling usually starts (moving the wind-down from 23:00 to 22:30 for Maya) and which breaks the user actually takes (walks first, since breathing was always skipped). The 14-day [simulated behaviour log](data/behaviour-log-simulation.csv) shows the intended effect: scrolling after 22:00 falls from an average of 53 to 25 minutes, and mood rises from 2.6 to 3.8. These are simulated numbers that illustrate the design, not test results.

**Future integrations:** on-device sentiment analysis of journal entries (opt-in), wearable sleep data for better wind-down timing, calendar sync around exams, and the phones' own screen-time APIs for accurate data.

## 6. Stage 5: Testing and iteration

📄 Full testing, test kit and results: [docs/stage5-testing.md](docs/stage5-testing.md)

**Iteration 1: heuristic review.** Version 1 was reviewed against Nielsen's 10 usability heuristics, and five problems were fixed. For example, the welcome screen's start button was hidden below the fold, the planner's support card pushed the plan off screen on low-mood days, and journal prompts hid the Save button.

| Before | After | Before | After |
|:-:|:-:|:-:|:-:|
| <img src="images/prototype-v1/06-planner.png" width="190" alt="Planner before"> | <img src="images/prototype/06-planner.png" width="190" alt="Planner after"> | <img src="images/prototype-v1/01-welcome.png" width="190" alt="Welcome before"> | <img src="images/prototype/01-welcome.png" width="190" alt="Welcome after"> |
| Large support card, overlapping times, crowded buttons | Compact support card, clear timeline, one row of actions | Start button below the fold | Start button always visible |

**Iteration 2: user testing.** Usability tests with 2–3 students follow the task script and Google Form in the [test kit](docs/stage5-testing.md#5-user-testing-results-and-iteration-2). Results and the changes they led to are recorded there.

## 7. Ethics, privacy and accessibility

- **Consent first:** personalisation is a choice on the welcome screen and can be turned off at any time.
- **Private by design:** the journal stays on the phone; no ads; data is never sold.
- **Not another addictive app:** max 3 nudges a day, silent at night, rewards only for offline actions, no endless feeds.
- **No guilt:** streaks survive a rest day, and the plant pauses instead of dying.
- **Transparent AI:** every suggestion has "Why?", and the planner shows which rules it used.
- **Safety:** three low-mood days in a row bring up a link to a free helpline; MindPatch says clearly that it is not a medical app.
- **Accessible:** all text passes WCAG 2.2 AA contrast (body text 13.7:1, buttons 5.5:1), emoji buttons have screen-reader labels, and everything works with a keyboard.

## 8. Impact and next steps

**Intended impact.** Fewer late nights spent scrolling, better sleep, and more awareness of how screen habits affect mood, for students who don't want to quit their phones. Following the WHO recommendations, it supports students with personal plans rather than blanket bans.

**How a pilot would measure it:** minutes of scrolling after 22:00 (from synced data), weekly mood trend, how often the wind-down is followed, nudge acceptance compared with dismissal, and usability and "felt pressured?" scores from the feedback form.

**Next steps:** larger touch targets for secondary buttons, real screen-time integration, a 2-week pilot with real students, and opt-in on-device sentiment analysis.

## 9. Running the prototype and repository structure

No installation is needed: open `prototype/index.html` in a browser. Deep links open a screen directly, for example `prototype/index.html?screen=planner&mood=2`.

```text
├── README.md                     this file
├── prototype/index.html          interactive prototype (HTML, CSS, JavaScript)
├── docs/
│   ├── stage1-empathize.md       research, competitor analysis, personas, problem statement
│   ├── stage2-ideation.md        HMW, SCAMPER, mind map, user flow, wireframes
│   ├── stage4-ai-logic.md        inputs, rules, flowchart, pseudocode, learning, simulation
│   ├── stage5-testing.md         heuristic review, iteration 1, accessibility, ethics, user test kit
│   └── figma-guide.md            how the Figma prototype was linked
├── data/behaviour-log-simulation.csv   14 days of simulated logs (open in Google Sheets)
├── images/                       exported screens and boards for every stage
└── visuals/                      source files for the boards and the screenshot script
```

## 10. References

- Case, A. (n.d.). *Principles of calm technology*. Calm Tech Institute. https://calmtech.com/
- Eyal, N. (n.d.). *The Hooked Model: How to manufacture desire in 4 steps*. NirAndFar. https://www.nirandfar.com/how-to-manufacture-desire/
- Nakshine, V. S., Thute, P., Khatib, M. N., et al. (2022). Increased screen time as a cause of declining physical, psychological health, and sleep patterns: A literary review. *Cureus, 14*(10), e30051. https://doi.org/10.7759/cureus.30051
- Nielsen, J. (2024). *10 usability heuristics for user interface design*. Nielsen Norman Group. https://www.nngroup.com/articles/ten-usability-heuristics/
- Odgers, C. L., & Jensen, M. (2020). Adolescent mental health in the digital age: Facts, fears and future directions. *Journal of Child Psychology and Psychiatry, 61*(3), 336–348. https://doi.org/10.1111/jcpp.13190
- Ryan, R. M., & Deci, E. L. (2000). Self-determination theory and the facilitation of intrinsic motivation, social development, and well-being. *American Psychologist, 55*(1), 68–78. https://doi.org/10.1037/0003-066X.55.1.68
- Syuma, K. (2025, May 23). *3 behavioral models to design habit-forming onboarding experiences*. Delight Path. https://news.delightpath.com/p/3-behavioral-models-to-design-habit
- Thakkar, A., Gupta, A., & De Sousa, A. (2024). Artificial intelligence in positive mental health: A narrative review. *Frontiers in Digital Health, 6*, 1280235. https://doi.org/10.3389/fdgth.2024.1280235
- Thaler, R. H., & Sunstein, C. R. (2008). *Nudge: Improving decisions about health, wealth, and happiness*. Yale University Press.
- World Health Organization Regional Office for Europe. (2025). *Addressing the digital determinants of young people's mental health and well-being: Policy brief. Web annex: Findings from evidence review and policy mapping* (WHO/EURO:2025-12187-51959-79851). https://iris.who.int/handle/10665/381480

The full reference list is in [Stage 1](docs/stage1-empathize.md#references).

**AI use:** an AI assistant (Claude, by Anthropic) helped summarise research sources, draft this documentation and code the HTML prototype.
