# Design: a guided way to label an area

**Status:** DESIGN (Sean and Claude, since 2026-12-31). A first version is built: Documentation_HandTrace_GUIdesign_labelArea.md.

## Review now

- T002, in Documentation_HandTrace_GUIdesign_labelArea.md.

## 1. The question

Sean, 2026-12-31: "how do we guide the user most clearly, simply, and quickly through a series of labeling steps, without having them get lost in huge numbers of details, and yet providing the details as needed and when needed?" The purpose, the users, the areas and the limits are in README.md, "About The Project"; Sean's full words are in Documents/Claude/decisions.md, D016 and D017.

## 2. Decided so far

- **Users (Q013):** the target is a new student. The most common user is a trained lab member; the first is likely Sean or a researcher.
- **Areas (Q014):** seven stages, from a simple road without intersections to a signalized junction (README.md).
- **Platform (Q015, Q024):** one MATLAB window.
- **Layout (Q023, D023):** F4, one row of steps per road, first; F5 later, as a second view for new students.
- **First real place (Q025):** the public road beside the test track.
- **Order of steps (Q016):** locked by need. A step opens only when the steps it depends on are done; independent steps are free.
- **Several roads (Q017):** Sean leans toward guiding the user to do the whole-area steps first, then finish one road at a time. The user may also pick any open step of any road.
- **Details of the first version (Q018):** to be taken from ASAM OpenDRIVE, not asked: section 3.
- **Saved form (Q019):** a MATLAB file in the same layers as OpenDRIVE; .xodr files later.
- **Mock-ups (Q021):** pictures of all ideas first; the two or three that Sean picks are then made clickable.
- **Reference lines (Q020):** found last, from the travel paths: section 6.
- **Frame (D021, D022):** a short flowchart; its boxes are in section 4. Travel comes before paint.
- **Helpers (D021, D022):** small functions inside a step that take over repeated clicking; never one that runs the whole process. What a helper or a template makes can always be corrected. At least one easy helper may belong in the first version, since students gave up after one or two steps because of the clicking.
- **Four states for every item (D022):** not looked at; looked, none; present; cannot see.
- **Every label keeps** its author, date and source picture from the first day, so that labels of several people can be merged later (D022).
- **Examples (D022):** each step shows the same place as started, good enough and finished.
- **Vehicle classes (D022):** a label can say for which vehicle types a marking or path cannot be driven. The types are in README.md, "Vehicle Types".
- **Work zones (D022):** dated, or a separate layer.
- **Dropped or later (D021):** the interview layout is dropped. When something changes after it was labeled, what hangs on it is marked "check again"; this and merging are thought through once the process works.
- **Markings are strong suggestions, not requirements (D020).** They are labeled where they are painted; lanes and vehicle paths are not forced onto them, since markings are sometimes in error or not feasible for vehicle motion.

## 3. What ASAM OpenDRIVE 1.7.0 says

Read on 2026-12-31: chapters 4.3, 4.4.2, 6.6, 7.1, 7.5, 8 to 8.4.1, 9 to 9.5.3, 9.6 to 9.6.3, 10 to 10.3, 11, 11.2, 11.5, and the start of 12. Not read: the other chapters, among them direct and virtual junctions in detail, tunnels, bridges and railroads. Newer versions were not compared.

| Layer | What the standard asks for | Needs first |
|---|---|---|
| Bounding box | North, south, east and west limits, in meters, in the file header (4.4.2) | nothing |
| Exact boundary (polytope) | Not in the header or in the list of elements (4.3): it would be an addition of this repo | nothing |
| Travel paths | No element of that name. Links between roads (8.2) and connecting roads in junctions (10.3) hold the network | nothing |
| Reference line | Exactly one per road, without leaps, made of lines, arcs, spirals and cubic curves. Spirals are recommended between a line and an arc (7.1, 7.5) | travel paths, to know the roads |
| Lane sections | A new section starts wherever the number of lanes changes (9.2) | reference line |
| Lanes | **Required:** a center lane, and at least one lane with a width. Each has a type; shoulder, border, curb, median, sidewalk and parking are lane types too (9, 9.5.3) | lane section |
| Lane shape | Either the width, or the position of the outer border. The standard calls borders easier for data from automatic measurements (9.5.2) | lanes |
| Lane markings | Belong to the outer border of a lane, or to the center lane; type, color, width, length of paint and of gap (9.6) | lanes |
| Junctions | Only where the link between roads is ambiguous, not where two roads meet (10.1). Their connecting roads link lanes to lanes | the roads' lanes |
| Objects | Parking spaces, crosswalks, barriers, buildings, trees; placed by distance along and beside a reference line (11) | reference line |
| Signals | Signs, traffic lights, and markings that control traffic; placed the same way (12) | reference line |
| Elevation | Along the reference line; zero if not given (8.4.1). A picture from above does not show it | reference line |

What follows from it:

- **The dependencies are real.** Nearly everything hangs on the reference line, and markings hang on lanes. This supports Q016 B.
- **Road edges are not a separate step.** Shoulder, curb and border are lanes. Barriers are objects.
- **Paint and lane may differ, but only as an offset.** By default a marking sits on the lane border (9.6). Where the paint runs elsewhere, the standard stores its distance from the border (`tOffset`, and `sway` in 9.6.3, meant mainly for construction sites). So a lane can stay where vehicles can drive while the marking stays where it is painted (D020).
- **Open: does tracing paint have to wait for lanes?** In the standard, a marking belongs to a lane. Answered by D021 and D022: travel and lanes come first. Students who started with the paint lost sight of how vehicles travel.
- **A parking lot fits,** if its aisles are roads and its stalls are objects of those roads (11.5). A driveway into a lot may be a "virtual junction" of the main road (10, table 42). Not tried on the Reber lot.

## 4. The steps: a flowchart

Accepted by Sean as the starting point (D022). For the whole area:

1. **Outline the area:** the exact boundary. The tool can take the bounding box from it.
2. **In, out, and where:** where vehicles come in and go out; then where they can go, or where they cannot, whichever the user finds easier to draw.
3. **Travel paths** between the ways in and out.
4. **Roads and junctions:** the paths are split, which gives the list of parts.
5. **For each road:** lanes (how many, where the number changes, their edges and types, and the road's smooth reference line), then paint, then objects.
   For each junction, when the lanes of its roads are done: its connections, lane to lane.
6. **Check:** disagreements, "nothing there", and what is still open. Never locked.

The user can stop after any box and still has a valid, partly labeled map.

*Proposal for stage 1, a simple road:* all boxes; no junction occurs, and objects are optional.

## 5. One road at a time, or one step everywhere?

*Claude's view:* it supports Sean's approach (Q017). In OpenDRIVE each road holds its own reference line, lanes, markings, objects and signals, so a finished road is a complete, usable piece, and a partly labeled area still makes sense.

**Weakest point:** where two roads meet. A new road has to start exactly where its neighbor ends (7.1), and linked lanes have to fit (8.2). Finished one at a time, the second road may not match the first. Remedy to test: the shared end points are fixed in step 4, and each new road starts with the lanes its neighbor has there. Stage 2, a simple intersection, would show whether that is enough.

The free choice also has a use of its own: doing the markings of all roads in one go may be quicker for a trained user. With locks by need, it cannot break anything, since only open steps can be picked.

## 6. From rough travel areas to smooth reference lines

*Sean's idea (Q020, D019):* find the rough things first, and let the smooth reference line come last:

1. probable travel areas, with their likely room for lanes (most important in parking lots);
2. from these, probable lane areas;
3. from these, probable turning areas and junctions. A simple simulated passenger car, driven by parking maneuvers or a driver model, shows the likely paths; the Path library then finds where these paths suggest that junctions start and end;
4. last, a road reference line that fits these and is smooth.

*Claude's view, from reasoning, nothing tested:*

- It fits the standard better than starting with the line, which has to belong to one road; the roads have to be known first.
- A car whose steering turns at a limited rate drives paths whose curvature has no jumps, which is what spirals are for (7.5).
- **Weakest point:** the simulation shows what a car could drive, and there is no single correct answer to check it against. Paint is strong evidence but can be wrong (D020); in an open lot many paths are possible. So the simulation and the paint check each other: where they disagree, the tool shows it to the user and changes neither. Small test: simulate one bend of a public road and one turn into a Reber aisle, compare with hand-drawn centers and with the paint, and look at every place where they differ.
- A driven path is not the reference line itself: that usually runs in the center of the road (7.1), and cars drive beside it.
- **To keep the first version simple:** the user sketches the rough travel areas and paths by hand, in the same form the simulation would later produce. Then the simulation can replace the sketch without a change to the interface.

**From the Think session (D021, D022):**

- **Several vehicle types** are simulated, from short to long wheelbase, and in some places buses and large trucks.
- **The spread of many drives has several causes:** different destinations, different vehicles, different drivers. The drives are grouped by entrance and exit first, and by points between them where that helps; only then does the spread say something about uncertainty.
- **Where paint could not be driven,** in Sean's experience: near junctions, where stripes extend too far; turn lanes painted with too tight a curve; work zones. It is worse for buses and large trucks.
- **The simulation needs to know where the pavement and the islands are.** That is why box 2 asks for it.
- **The Carnegie Mellon paper of 2010** (Seo and others, IROS 2010; most of its six pages read) finds the aisles of a lot from one aerial picture. Its only vehicle check is that an aisle is about as wide as a parking spot; turns are not checked. Ideas may be borrowed, not the approach.

**What exists already, from reading, nothing run:**

- **Path library:** `fcn_Path_branchingPointOfPaths` finds where paths split; `fcn_Path_calculateDecisionPoint` does it from the average path and the spread of many drives per route.
- **VDClass, `Functions/Parking`** (written by Sean, October 2026): given a start pose, a goal pose and one turn shape, `fcn_VD_parkingCalcEntryArcExitPaths` returns a straight, a turn and a straight that join them. Negative distances mean backing up. It needs no simulation in a loop, so many pairs of poses can be tried.
  - *What it does not do:* a word search of that folder found no check for obstacles, curbs or islands.
  - *Vehicle types:* the turn shape is an input, so each vehicle type would need its own. The examples use one car with a 2.7 m wheelbase.
  - *Smallest useful test (W023):* one turn from a Reber aisle into a stall, for a car and for a bus shape, checked against the lot's edge.

Open: how a one-lane and a two-lane area are told apart.

## Plan

1. Done: questions, the Think session, nine mock-up pictures, and a first working version of layout F4.
2. Sean tries it on the road beside the test track (T002); then it is refined, place by place.
3. Later helpers, from Sean (D023): find parking stalls in the picture, since their sizes are fairly standard (RANSAC or Hough transform); show the area each simulated vehicle sweeps, and use it for later tests, such as of places that cannot be seen.

## Tests for the user

(none yet)

## Open questions

See Documents/Claude/work_queue.md, "Waiting on the user".

## Change log

- 2027-01-01, Claude: results of the Think session in sections 2, 4 and 6 (D021, D022); the steps are now the flowchart; what exists in the Path library and VDClass. Mock-ups made, in their own file.
- 2026-12-31, Claude: sections 2, 3 and 6 corrected after Sean's note that markings are suggestions, not requirements (D020).
- 2026-12-31, Claude: Q019 to Q021 answered (D019); section 6 added.
- 2026-12-31, Claude: first version, from Sean's message and answers of the morning (Q013 to Q018) and from reading the standard.

## Sources

- ASAM OpenDRIVE 1.7.0: <https://www.asam.net/fileadmin/Standards/OpenDRIVE/ASAM_OpenDRIVE_BS_V1-7-0.html>. Claude's copy, with a text version to search, is outside the repo in `Project_HandTrace\scratch\reference_OpenDRIVE\`.
