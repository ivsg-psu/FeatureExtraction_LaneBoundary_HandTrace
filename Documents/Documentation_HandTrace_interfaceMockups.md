# Mock-ups: the flowchart interface

**Status:** PICTURES FOR REVIEW (2027-01-01). Nothing here works yet. Sean picks two or three layouts, and those are then made clickable (D019).

## Review now

- **Q023:** which two or three of the layouts F1 to F6 should become clickable? Claude suggests F5 and F4.
- While looking, for each layout: would a new student know what to do next?

## 1. What is the same in every picture

All pictures show one made-up place, so that only the layout differs. Layouts F1 to F6 show the same moment, in the middle of the work, because every layout looks clean when it is empty:

- Road 1 is finished, and someone looked for objects there and found none.
- Road 2 has its lanes, and its paint is half traced. That is the current task.
- The parking lot's aisle has not been started.
- At the junction, the yellow line is painted too far into Road 1 (the warning sign).

The boxes are those of the flowchart (D022): outline; in, out, and where; travel paths; roads and junctions; then lanes, paint and objects for each road; check.

| Sign | Meaning |
|---|---|
| Green check | done |
| Green circle with a line through it | looked, and there is nothing there |
| Orange triangle | the current task |
| Empty circle | open, not started |
| Gray lock | opens when the step before it is done |

"Check" is never locked, since a user may stop after any box. The junction waits for the lanes of its roads.

## 2. Six layouts

### F1. Flowchart at the side

The whole flowchart stays in view, with the current task in a card below it.

![F1: the whole flowchart on the left, the task below it, the map on the right](../Images/interfaceMockups_F1_flowchartAtTheSide.png)

- **Good:** the user always sees where they are, and how the roads branch.
- **Weakest point:** three roads fill the width. With ten roads, it needs scrolling or smaller boxes. The task card is squeezed, so the example pictures are one click away.

### F2. A line across the top

The flowchart is one line, like stations on a rail line. The task is a bar at the bottom.

![F2: the steps in one line across the top, the task in a bar at the bottom](../Images/interfaceMockups_F2_lineAcrossTheTop.png)

- **Good:** the map gets the full width. It is the simplest to read.
- **Weakest point:** only one road is visible at a time. What is still open elsewhere is hidden.

### F3. The flowchart as the home page

The flowchart fills the screen, with a small picture in each box. A click opens only that task; the flowchart comes back when it is done. The right third of the picture shows the screen after the click.

![F3: the flowchart as a full page with small pictures, and the task screen it opens](../Images/interfaceMockups_F3_flowchartAsHomePage.png)

- **Good:** the small pictures show what each step produces, and the task screen has nothing else on it.
- **Weakest point:** two screens. The user goes back and forth, and cannot see the flowchart while working.

### F4. One row per road

Below the map, each road has its own row of boxes.

![F4: the map and the task on top, one row of boxes per road below](../Images/interfaceMockups_F4_oneRowPerRoad.png)

- **Good:** it shows at a glance what is missing, and any open box of any road can be picked. This suits a trained user, who may want to do the paint of all roads in one go.
- **Weakest point:** it shows 15 boxes at once, which may feel like the long list that made students give up. The map is the smallest of all layouts.

### F5. Only the current box is open

The flowchart is one column. The current box opens and holds the task; all others stay one line high.

![F5: a column of boxes, with the current one opened to show the task](../Images/interfaceMockups_F5_currentBoxOpens.png)

- **Good:** one place to look at. The order is visible, and the examples and buttons are where the eye already is. It stays the same size with any number of roads.
- **Weakest point:** the other roads are behind "switch road", so the user does not see that the lot has not been started.

### F6. Progress on the map

Each road carries its own small progress sign on the map. The task card is joined to the road it belongs to.

![F6: the full map, with a small progress sign on each road](../Images/interfaceMockups_F6_progressOnTheMap.png)

- **Good:** the largest map, and progress is shown where the work is.
- **Weakest point:** the order of work is the least visible, and signs cover the map when roads are close together. Sean expects this kind to need a simpler one first (D021).

## 3. Inside a step

These three are independent of the layout that is chosen.

### V1. The first question: in, out, and where

The user marks where vehicles come in and go out, then draws either where they can go or where they cannot. Here the roads were drawn the first way, and the lot the second way.

![V1: entrances marked on the map, roads drawn as can go, lot edge and island drawn as cannot go](../Images/interfaceMockups_V1_inOutAndWhere.png)

The three small pictures show the same place as started, good enough, and finished.

**Weakest point:** if both ways are used in one area, the tool has to handle a gap or an overlap between them. This is not worked out.

### V2. A helper inside a step

The user draws the first stall and clicks where the row ends; the tool fills in the rest. Every line can be corrected afterwards.

![V2: one stall drawn by hand, eleven more filled in by the tool](../Images/interfaceMockups_V2_helperInsideAStep.png)

The result is marked "made by a helper, not checked" until the user accepts it. The click counts are counted on paper, not measured: 13 lines with 2 clicks each by hand; 4 for the first stall, 1 for the end and 1 to accept with the helper.

**Weakest point:** rows that are curved, or stalls of unequal width.

### V3. Check, and "nothing there"

The list shows what needs a look: paint that some vehicles cannot follow, places that cannot be seen, places nobody has looked at, and helper results nobody has checked.

![V3: a list of four things to look at, with a car and a bus turning on the map](../Images/interfaceMockups_V3_checkAndNothingThere.png)

- The car and the bus are drawn by hand to show the idea. Nothing was simulated.
- Work zones are a separate layer with a date, switched on or off (D022).

## 4. Claude's suggestion

**F5 for the student, with F4's rows behind "switch road".** F5 shows one thing to do, and the rows show a trained user everything at once. The same flowchart is behind both, so this is one tool with two views.

What would show this is wrong: a student with F5 on screen cannot say, within a few seconds, what to do next, or does not notice that the lot has not been started. Showing F5 and F1 to one or two students, and asking "what would you do next?", would test it before anything is built.

## Plan

1. Sean picks two or three layouts (Q023).
2. Claude makes them clickable, with the made-up place.
3. One or two students try them, if Sean agrees.
4. The platform is chosen (MATLAB window, two MATLAB windows, or a web page; D017), and one is built.

## Tests for the user

(none yet; they come with the clickable versions)

## Open questions

See Documents/Claude/work_queue.md, "Waiting on the user".

## Change log

- 2027-01-01, Claude: first version. Six layouts and three views inside a step.

## Sources

- The design and the decisions behind it: Documentation_HandTrace_guidedLabeling.md; Documents/Claude/decisions.md, D016 to D022.
- The pictures are drawn by a MATLAB script outside the repo: `Project_HandTrace\scratch\claudeRun_interfaceMockups.m`.
