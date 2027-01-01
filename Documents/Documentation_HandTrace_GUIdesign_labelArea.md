# GUI design: fcn_HandTrace_labelArea

**Status:** FIRST WORKING VERSION (2027-01-01), for Sean to try (T002). Tested hidden, through its own buttons; no person has used it with a real mouse yet.

## Review now

- T002, below: label the road beside the test track from start to end.

## 1. What it is

Layout F4 of Documentation_HandTrace_interfaceMockups.md, in one MATLAB window (Q024): the map, the task, and one row of boxes per road. Why this layout: D023 in Documents/Claude/decisions.md.

![The road beside the test track, with the lines the tool placed](../Images/GUIdesign_labelArea_firstRealRoad.png)

*The first real place: about 250 m of the public road beside the test track. Claude gave six points along the yellow line and a lane width of 3.05 m; the tool placed the three painted lines. Pink behind a line means: made by a helper, not accepted yet. By eye, the lines lie on the real paint or within about half a meter of it, in the two places looked at closely.*

## 2. The window

- **Top line:** what to do now; on the right, when the labels were last saved.
- **Map** (left): satellite picture. Drag moves it and the wheel zooms, also while drawing.
- **Task** (right): the step being worked on: its question, its tools, and the answer buttons.
- **Rows** (bottom): one row for the area, one that opens a step for all roads at once, then one per road and junction. They scroll in both directions.

| Sign in a box | Meaning |
|---|---|
| check mark | done |
| empty set | looked, nothing there |
| ? | looked, cannot see it |
| ! | check again: something before it was changed |
| half circle | started |
| circle | open |
| lock | needs an earlier step first |
| triangle, orange | the current step |

## 3. The steps

1. **Outline:** one or more polygons, or what is on the screen. A piece of a road, or several short pieces, are fine.
2. **In, out, where:** arrows for in, out and both ways; areas where vehicles can go, or cannot.
3. **Paths:** lines.
4. **Roads:** one road from each path, or drawn by hand; junctions as points.
5. For each road: **Lanes** (how many each way, and their width, from a center line), **Paint**, **Objects**. For each junction: **Connections**.
6. **Check:** the list of what is missing. Never locked.

**For all roads at once:** the buttons of the second row open a step for every road where it is not locked. Lanes, the usual paint, and the answers then apply to all of them. A line drawn by hand goes to the nearest road.

**The helper for paint:** "Put the usual lines" places a line at each lane border, with the paint that is usual there. It does not look at the picture. What a person drew, moved or accepted stays when it runs again.

## 4. Rules in the code

- Which step is open: `fcn_HandTrace_labelStatus`, in one place.
- What a saved file looks like: `fcn_HandTrace_emptyLabels`, in one place. The layers follow OpenDRIVE: a road holds its lanes, paint and objects.
- Every change is saved at once, into a new file that then takes the place of the old one. Undo goes back 50 changes, until the window is closed.
- Each label keeps its author, date, map picture and zoom, and whether a helper made it.
- "Nothing there" is refused while the step holds labels, and "Done" while it holds none.

## 5. Known limits

- **The map's pictures do not line up exactly.** At the test track's road, the picture from zoom 20 on lies 1.1 m to the side of the one at zoom 19 (measured across the road, on all three painted lines). The tool therefore asks the user to zoom in to 20 before tracing lanes or paint. Which of the two pictures is correct is not known.
- **Labels are not checked against surveyed positions.**
- A road has one number of lanes along its whole length, and one lane width.
- The center line is a line through the clicked points; no smooth curves yet.
- A path is used as the road's center line, which only fits when it was drawn along the middle.
- Not in this version: example pictures for each step, the stall helper, vehicle paths, dated layers.

## Plan

1. Sean tries it (T002).
2. Fix what gets in the way.
3. Next places, in Sean's order (README.md): a simple intersection, the test track, the Reber parking lot.
4. Candidates for the next helpers: lines found in the picture (see below), and the row of stalls.
5. View F5, for new students.

**Finding the lines in the picture looks possible.** Averaged along 40 m of this road, the brightness across it shows a clear peak at each of the three painted lines, at both zooms. So the tool could move a guessed line onto the real paint. Seen on one straight road with good paint only; worn paint, shade and curves are not tried.

## Tests for the user

### T002: label the road beside the test track

Why Sean: Claude could not see the window or use a real mouse in the hidden tests. Code has checked the steps, saving, undo, and the locks.

In MATLAB, in the repo's folder:

```
script_demo_HandTrace
fcn_HandTrace_labelArea
```

Close the demo menu after the first line. Then work from box 1 to "Check". Please judge:

1. Does moving and zooming the map while drawing feel right? Does a click ever get lost, or count twice?
2. At each step, was it clear what to do next?
3. Where did it become tedious?
4. Do the texts and boxes fit, and are the signs easy to read?

The labels are saved in `Data/Labels`. Closing the window at any time loses nothing.

## Open questions

See Documents/Claude/work_queue.md, "Waiting on the user".

## Change log

- 2027-01-01, Claude: first version.
