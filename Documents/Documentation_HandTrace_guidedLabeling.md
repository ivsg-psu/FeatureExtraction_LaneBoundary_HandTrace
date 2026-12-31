# Design: a guided way to label an area

**Status:** DESIGN, questions being answered (Sean and Claude, since 2026-12-31). Nothing here is built. Next: a few more questions, then a Think session, then 5 to 10 mock-ups.

## Review now

- Section 4: does the proposed order of steps, taken from ASAM OpenDRIVE, match what Sean has in mind?

## 1. The question

Sean, 2026-12-31: "how do we guide the user most clearly, simply, and quickly through a series of labeling steps, without having them get lost in huge numbers of details, and yet providing the details as needed and when needed?" The purpose, the users, the areas and the limits are in README.md, "About The Project"; Sean's full words are in Documents/Claude/decisions.md, D016 and D017.

## 2. Decided so far

- **Users (Q013):** the target is a new student. The most common user is a trained lab member; the first is likely Sean or a researcher.
- **Areas (Q014):** seven stages, from a simple road without intersections to a signalized junction (README.md).
- **Platform (Q015):** decided after the mock-ups.
- **Order of steps (Q016):** locked by need. A step opens only when the steps it depends on are done; independent steps are free.
- **Several roads (Q017):** Sean leans toward guiding the user to do the whole-area steps first, then finish one road at a time. The user may also pick any open step of any road.
- **Details of the first version (Q018):** to be taken from ASAM OpenDRIVE, not asked: section 3.
- **Saved form (Q019):** a MATLAB file in the same layers as OpenDRIVE; .xodr files later.
- **Mock-ups (Q021):** pictures of all ideas first; the two or three that Sean picks are then made clickable.
- **Reference lines (Q020):** a direction, for the Think session: section 6.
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
- **Open: does tracing paint have to wait for lanes?** In the standard, a marking belongs to a lane. A person, however, sees the paint first, and it is evidence for where the lanes are. The tool could let the user trace paint early and attach it to a lane later. For the Think session, since it touches Q016.
- **A parking lot fits,** if its aisles are roads and its stalls are objects of those roads (11.5). A driveway into a lot may be a "virtual junction" of the main road (10, table 42). Not tried on the Reber lot.

## 4. Proposed steps

*Written before Sean's answer to Q020; steps 3 to 5 may change with section 6.*

For the whole area:

1. Bounding box.
2. Exact boundary.
3. Travel paths. The tool splits them into roads and junction spots, and this gives the list of parts.

For each road:

4. Reference line.
5. Lanes: how many, where the number changes, their edges and types (driving, shoulder, curb).
6. Lane markings.
7. Objects and signs.

For each junction, when the lanes of its roads are done:

8. Connections, lane to lane.

*Proposal for stage 1, a simple road:* steps 1 to 6. Step 7 is optional, and step 8 does not occur.

## 5. One road at a time, or one step everywhere?

*Claude's view:* it supports Sean's approach (Q017). In OpenDRIVE each road holds its own reference line, lanes, markings, objects and signals, so a finished road is a complete, usable piece, and a partly labeled area still makes sense.

**Weakest point:** where two roads meet. A new road has to start exactly where its neighbor ends (7.1), and linked lanes have to fit (8.2). Finished one at a time, the second road may not match the first. Remedy to test: the shared end points are fixed in step 3, and each new road starts with the lanes its neighbor has there. Stage 2, a simple intersection, would show whether that is enough.

The free choice also has a use of its own: doing the markings of all roads in one go may be quicker for a trained user. With locks by need, it cannot break anything, since only open steps can be picked.

## 6. From rough travel areas to smooth reference lines (for the Think session)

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

Open for the session: what the user draws first (edges of the travel area, or a path with a width); how a one-lane and a two-lane area are told apart; which Path library functions exist for step 3 (not checked).

## Plan

1. More questions to Sean, in small groups.
2. A Think session.
3. Mock-ups, 5 to 10, all showing the same task, so that they can be compared.
4. Refine a few, then build.

## Tests for the user

(none yet)

## Open questions

See Documents/Claude/work_queue.md, "Waiting on the user".

## Change log

- 2026-12-31, Claude: sections 2, 3 and 6 corrected after Sean's note that markings are suggestions, not requirements (D020).
- 2026-12-31, Claude: Q019 to Q021 answered (D019); section 6 added.
- 2026-12-31, Claude: first version, from Sean's message and answers of the morning (Q013 to Q018) and from reading the standard.

## Sources

- ASAM OpenDRIVE 1.7.0: <https://www.asam.net/fileadmin/Standards/OpenDRIVE/ASAM_OpenDRIVE_BS_V1-7-0.html>. Claude's copy, with a text version to search, is outside the repo in `Project_HandTrace\scratch\reference_OpenDRIVE\`.
