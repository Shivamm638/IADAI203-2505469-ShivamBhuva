# Building the clickable Figma version (about 20 minutes)

The working prototype is the web version in [`prototype/index.html`](../prototype/index.html). The brief also asks for a Figma prototype link, so this guide turns the exported screens into a clickable Figma prototype using Figma's free plan.

## 1. Set up the file

1. Sign in at [figma.com](https://www.figma.com) and create a **New design file** called *MindPatch prototype*.
2. Press **F** (Frame) and choose **iPhone 13 / 14** (390 × 844) from the right panel. Make 8 frames and name them: `Welcome`, `Home`, `Mood`, `Screen time`, `Planner`, `Journal`, `Habits`, `Tips`.
3. Drag each image from [`images/figma/`](../images/figma/) onto its frame. Select the image, set it to **Fill**, and make it the full size of the frame (390 × 844).

## 2. Add hotspots

For each button, draw a rectangle (**R**) over it, set its fill to 0% opacity and name it after the button. In the **Prototype** tab, drag the blue circle from the rectangle to the target frame and choose **On tap → Navigate to → Smart animate** (300 ms).

| Frame | Tap area | Goes to |
|---|---|---|
| Welcome | **Let's start** button | Home |
| Home | Any mood emoji | Mood |
| Home | Screen time card | Screen time |
| Home | Next break card | Planner |
| Home | Streak plant card | Habits |
| Home | Tip of the day card | Tips |
| Home | Three good things card | Journal |
| Every frame with a tab bar | Home / Mood / Planner / Journal / Habits tabs | The matching frame |
| Screen time, Tips | Back button (‹) | Home |
| Screen time | **Plan a calmer evening** | Planner |
| Mood | **Save mood** | Home |
| Journal | **Save today's note** | Habits |

## 3. Share the link

1. In the Prototype tab, set **Device** to iPhone 13 / 14 and the **starting frame** to Welcome.
2. Click **Present** (▶) to test it.
3. Click **Share prototype**, set access to **Anyone with the link can view**, copy the link, and paste it into the README next to "Figma prototype".
