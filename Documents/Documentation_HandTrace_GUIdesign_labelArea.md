# GUI design: fcn_HandTrace_labelArea

**Status:** FOURTH VERSION (2027-01-01), with kinds of objects and the pavement wizard. Tested hidden, through its own buttons; clicks and drags of a real mouse cannot be tested that way.

## Review now

- T002e, below: the pavement wizard, and the kinds of objects.
- The wizards, under "Plan": the next ones.

## 1. What it is

Layout F4 of Documentation_HandTrace_interfaceMockups.md, in one MATLAB window (Q024): the map, the task, and one row of boxes per road. Why this layout: D023 in Documents/Claude/decisions.md.

![The road beside the test track, with the lines the tool placed](../Images/GUIdesign_labelArea_firstRealRoad.png)

*The first real place: about 250 m of the public road beside the test track. Claude gave six points along the yellow line and a lane width of 3.05 m; the tool placed the three painted lines. Pink behind a line means: made by a helper, not accepted yet. By eye, the lines lie on the real paint or within about half a meter of it, in the two places looked at closely.*

## 2. The window

- **Top line:** what just happened, or what to do now, on yellow. Every press of a button gets an answer here.
- **Map** (left): satellite picture. Drag moves it and the wheel zooms, also while drawing; a movement of 4 pixels or less is a click. The tool moves the map itself, without MATLAB's own dragging, which did not work in Sean's window (the new way does: T002d). MATLAB's own map toolbar is off, since a click on it would also count as a click on the map. The points of the current step are white circles, larger while they can be moved.
- **Line below the map:** zoom buttons, the zoom level with the size of a pixel and whether it is enough for paint, the place of the mouse, when the labels were last saved, "Undo", and "Save and close".
- **Task** (right): the step being worked on: its question, a count of what it holds, its tools, and the answer buttons. The tool in use is orange.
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
4. **Roads:** made from the paths (`fcn_HandTrace_roadsFromPaths`), or drawn by hand; junctions as points. Paths side by side are the lanes of one road, and its center line runs between the two directions. A path alone is the middle of a two-way road.
5. For each road: **Lanes** (how many each way, their width, and a shoulder on each side with its own width), **Paint**, **Objects**. For each junction: **Connections**.
6. **Check:** the list of what is missing; a click on a line opens that step. Then "Save and close", or "Label another piece of this map". Never locked.

**Lanes** are entered in feet and saved in meters. Every change shows on the map at once: the center line is thick, the borders are thin and solid (dashed lines are only ever dashed paint), and the shoulders are see-through green strips (Q027). The strips show in every step; the word "shoulder" is written beside them in "Lanes" and "Check". In the file, they are the widths `ShoulderLeft` and `ShoulderRight` of the road's lanes.

**Paint:** each line has its number and name on the map and in a list. "?" marks a guess of the tool, until "Done". A line chosen in the list lights up on the map, and its kind can be changed there. Paint is drawn in its real size on the ground, at every zoom: stripes 6 inches wide, the two of a double line 6 inches apart, broken lines 10 ft long with 30 ft gaps, as `fcn_HandTrace_standardMarkings` lists them. A line one pixel wide along each stripe keeps it in sight when the map is zoomed out. The dashes show the kind of line; they are not yet the real dashes (W028).

![Paint in its real size, on a copy of Sean's labels](../Images/GUIdesign_labelArea_realSizePaint.png)

![Each painted line with its name; the double yellow line is chosen in the list](../Images/GUIdesign_labelArea_namedPaint.png)

**For all roads at once:** the buttons of the second row open a step for every road where it is not locked. Lanes, the usual paint, and the answers then apply to all of them. A line drawn by hand goes to the nearest road.

**The helper for paint:** "Put the usual lines" places a line at each lane border, with the paint that is usual there. It does not look at the picture. When it runs again, for example after the lanes were changed, it replaces its own lines, also accepted ones; what a person drew or corrected stays. Shoulders get no paint at their outer edge.

**Objects** have a group and a kind, from one list in `fcn_HandTrace_objectKinds`: 16 types of fences, 6 of poles, and so on (D026). For the kind "Other", a field opens to type anything. A fence is drawn as a line, its posts as points. The list of objects takes several at once: choose them, then "Chosen ones: this kind". On the map each object has its number, and the first of each kind its name. The list also says whether a camera sees through a fence (Claude's estimate, from the descriptions Sean gave), and how bad a crash is where Sean said so: a telephone pole can kill, a fence post usually does not. How strongly each kind returns LIDAR is not in it yet (W030).

![Objects with their numbers: one telephone pole, and fence posts](../Images/GUIdesign_labelArea_objectKinds.png)

**The helper for the pavement:** in "Lanes", press "Find pavement", and click plain pavement once in each lane. The pink area grows with each click, and the line on top says how wide the shoulders would be. "Set shoulders" accepts it: the two edges become lines whose points can be moved, and the shoulders get what is left beside the lanes. Nothing is changed before that. "Color spread" is suggested for each click and can be changed. A click on mixed colors, such as a car, is left out, and the tool says so. Backspace takes back a click, Escape stops.

![Two clicks, in yellow, found the pavement, in pink](../Images/GUIdesign_labelArea_findPavement.png)

## 4. Rules in the code

- Which step is open: `fcn_HandTrace_labelStatus`, in one place.
- Which kinds of objects there are: `fcn_HandTrace_objectKinds`, in one place.
- What a saved file looks like: `fcn_HandTrace_emptyLabels`, in one place. The layers follow OpenDRIVE: a road holds its lanes, paint and objects.
- Every change is saved at once, into a new file that then takes the place of the old one. Undo goes back 50 changes, until the window is closed.
- Each label keeps its author, date, map picture and zoom, and whether a helper made it.
- "Nothing there" is refused while the step holds labels, and "Done" while it holds none, or while a path has no road.
- A new outline takes the check off "In, out, where", "Paths" and "Roads"; a new arrow, off "Paths"; a new path, off "Roads". They show "!", and say what to add. Roads that are done stay done.
- A center line drawn more than 20 m from a road, measured at the middle, never replaces the road's own.

## 5. Known limits

- **The map's pictures do not line up exactly.** At the test track's road, the picture from zoom 20 on lies 1.1 m to the side of the one at zoom 19 (measured across the road, on all three painted lines). The tool therefore asks the user to zoom in to 20 before tracing lanes or paint. Which of the two pictures is correct is not known.
- **Labels are not checked against surveyed positions.**
- A road has one number of lanes along its whole length, and one lane width.
- The center line is a line through the clicked points; no smooth curves yet.
- Paths become one road only when they run side by side for at least 80% of the shorter one, 6 m apart or less on average. Paths that part at a junction are not split there yet.
- Not in this version: example pictures for each step, the stall helper, vehicle paths, dated layers.

## Plan

1. Sean tries it (T002e).
2. Fix what gets in the way.
3. Next places, in Sean's order (README.md): a simple intersection, the test track, the Reber parking lot.
4. Candidates for the next helpers: lines found in the picture (see below), and the row of stalls.
5. View F5, for new students.

**Finding the lines in the picture looks possible.** Averaged along 40 m of this road, the brightness across it shows a clear peak at each of the three painted lines, at both zooms. So the tool could move a guessed line onto the real paint. Seen on one straight road with good paint only; worn paint, shade and curves are not tried.

### The wizards (Sean, 2027-01-01, D025)

Each one proposes; the user accepts or corrects, and a guess stays marked "?" until then. Proposed order, since each uses the result of the one before (the order is Claude's, Q030):

1. **Pavement** (W026): built, see below.
2. **Paint** (W024): with the direction of the pavement known, lines are found across the road, with color, and whether solid or broken. What is saved is the real paint, with the real start and end of each dash (W028).
3. **Lanes** (W024): from the paint and the paved width. The shoulders are built already, from the lanes' outer border to the edge of the pavement.
4. **Going on along the road** (W027): the same in steps, in each direction, each step approved by the user; it stops at a junction, or when the fit gets poor.
5. **Poles** (W029): only as a trial. They are thin, and seen from above mostly by their shadows.

**The pavement wizard is built** (`fcn_HandTrace_findPavement`, `fcn_HandTrace_pavementEdges`), on Sean's idea: distance in hue and saturation, with the radius taken from the spread of the color around the click, at most 0.10. Measured on the road beside the test track, at zoom 20:

- 24 single clicks: 23 found their lane, and none took the grass. One lay on the car in the picture and is refused.
- Four pairs of clicks gave the same edges within 0.1 m: 4.10 to 4.15 m left and 3.80 to 3.90 m right of the center line. One more pair, in the tool, gave shoulders of 3.0 ft and 2.1 ft. Sean had set 3 ft on both sides.
- A click goes on for the whole 300 m looked at, past poles' shadows. A car in the lane stops it: click again behind the car. Where the yellow line ends, as at the junction in the south, it turns into the other lane.
- On a made-up road with known edges, they are found within 0.2 m. They lie a little too far inside, by about one pixel (0.11 m).
- The first click takes about 7 s for this 55 m of road, to read the picture, and about 20 s for 300 m; each further click 0.2 s.

![Two clicks on 300 m of the road beside the test track; black was not fetched](../Images/wizard_pavementWholeRoad.png)

Two traps in MATLAB's map pictures, both found on the way: for a large area, `readBasemapImage` gives the coarser picture of zoom 19 without saying so, which lies about 1 m to the side; and the names of the picture's owners are printed into each picture, where they hid a lane. The function reads small tiles, checks their resolution, and leaves the printed part out.

Weakest point: one straight road, good paint, one picture. Gravel, concrete, deep shade and worn paint are not tried. It needs the Image Processing Toolbox, and the internet.

**OpenDRIVE can hold the real paint.** Besides repeated patterns, version 1.7 has `<explicit>` road marks (section 9.6.2), for "irregular road markings that cannot be described by repetitive line patterns": single pieces, each with its own start and length. The standard says to use them for measured data.

## Tests for the user

### T002e: the pavement, and kinds of objects

Why Sean: whether the pink area fits the real pavement, and whether the steps feel quick, only a person can judge. Code has checked the steps, the numbers, and saving, also on a copy of Sean's labels.

In MATLAB, in the repo's folder:

```
fcn_HandTrace_labelArea
```

1. Open the box "Lanes" of Road 1. Press "Find pavement", and click once in each lane. Does the pink fit? Press "Set shoulders".
2. Try one click where it should fail: on the grass, on the car, on the edge. Is it clear what happened?
3. Open "Objects". Poles 2 to 12 look like fence posts: choose them in the list (click the first, Shift and click the last), set "Pole" and "Fence post", then "Chosen ones: this kind". Pole 1 looks like the telephone pole.
4. Draw the two fences as lines, kind "Welded wire or hog wire". Is a kind missing, or a list too long?
5. Is the double yellow line right, close up and far out? (left from T002d)

The labels are saved in `Data/Labels`. Closing the window at any time loses nothing.

## Open questions

See Documents/Claude/work_queue.md, "Waiting on the user".

## Change log

- 2027-01-01, Sean, 10:46 PM: "When drawing a new area, green checks should not be on unfinished items." Repaired as B017; a second fault found on the way, B018, in Documents/Claude/work_queue.md.
- 2027-01-01, T002d (Sean, 10:09 PM): "Dragging works now". Sean also finished "Objects" with 12 poles. Asked for: fences with types, a field for "Other", types of posts (words in D026). Built the same evening, with the pavement wizard.
- 2027-01-01, T002c (Sean, 8:16 PM), stopped at "Objects", since the map could not be moved. In Sean's words (the part on real paint and wizards is in D025):
  1. "Pan is still not working. Sean cannot figure out how to move the image (his attempt is to click and drag on the map). This is a major flaw because Sean cannot finish this labeling without that capability." Repaired as B015: the tool now moves the map itself.
  2. "The double yellow line in the middle has a spacing between the lines that is not fixed with zoom. [...] It should be a fixed (geometric) distance." Repaired as B016: all paint is drawn in its real size on the ground.
- 2027-01-01, Sean, 4:31 AM: "how are shoulders designated? [...] Since they have no markings, how can a user glance at the road copy and see where the shoulders edges area?" Answer: only in the lanes step, until then. Q027 A (Sean): a green strip, in every step.
- 2027-01-01, T002b (Sean, 4:13 AM), from step 4 to "Check", with one road. In Sean's words:
  1. "Step 4 works now, Road 1 row appeared."
  2. "Suggest we avoid dotted lines - they are very difficult to read and imply dashed line markings on the road itself, which is a cognitive error. Thin solid lines are fine in this case."
  3. "Unable to pan to a different area in "4.Roads" view."
  4. "Very odd that width of lanes is asking for meters. Standard width in US is 12 ft, exactly, which is hard to enter in meters."
  5. "Plot doesn't seem to update if I change width of lane in meters. Was expecting orange lines to become wider."
  6. ""Put the usual lines" - it's very hard to tell what the lines are, especially with the purple "underpaint". It might be good somehow in the panel to label the lines somehow with their designation - maybe alongside each line? Sean' can't tell if the usual lines are single or double yellow on the centerline, for example."
  7. "Added 2 lanes forward and 2 lanes backward, to allow shoulder definitions, but these didn't draw in until I left the lanes panel and came back."
  8. "As well, unclear how to add the shoulder lanes as a different width, in the Lanes category. Paint the usual lines doesn't work right with shoulders. Perhaps we should have a "add shoulders" option in the lane panel, and allow a width for these that is different than the normal lanes?"
  9. "Unclear what to do after step 6, "Check". Somewhat stuck - expecting a "save and exit" or "save and continue" or similar option."
- 2027-01-01, Sean, 3:40 AM: "Now when Sean zooms in, the image isn't updating correctly underneath". Repaired as B011: the map has one picture per whole zoom level and changes at the level itself, so the zoom now settles on whole levels and is never rounded up.
- 2027-01-01, T002, first round (Sean, 3:27 AM), steps 1 to 3 done, stuck at step 4. "Suggest showing zoom level. [...] Sean cannot tell what zoom level 19 or 20 is by using the zoom in or zoom out utility." "Having a LOT of trouble at Roads and Junctions panel figuring out how to draw a road. Double-clicking on "Make one road" button doesn't seem to work, "Draw a road" doesn't seem to work, and "Move a point" doesn't work (and is especially confusing with dotted lines, since cannot see where points are)." Repaired as B009 and B010, in Documents/Claude/work_queue.md.
- 2027-01-01, Claude: first version.
