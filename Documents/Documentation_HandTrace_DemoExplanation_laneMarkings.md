# Demo: pavement markings of US roads, to scale

*Script `DemoScripts/script_demo_HandTrace_laneMarkings.m`; it draws the markings that `fcn_HandTrace_standardMarkings` lists. Menu option 1 of `script_demo_HandTrace`.*

## How to run it

After `script_demo_HandTrace` has run once (it sets the path), type:
```
script_demo_HandTrace_laneMarkings
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_HandTrace_laneMarkings
```

## Panel by panel

Panels 2 to 5 show every road twice: from above, with a scale in feet, and from the road. A pink pointer marks the marking being described.

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: know the markings and their sizes | |
| 2 of 6 | A road with two lanes each way | Yellow: the traffic on the other side comes the other way. White: it goes the same way |
| 3 of 6 (6 steps) | Yellow lines | A broken line is 10 ft of paint and 30 ft of gap: three quarters of it is gap |
| 4 of 6 (10 steps) | White lines | A dotted line (3 ft of paint, 9 ft of gap) says that a lane ends or leaves |
| 5 of 6 (7 steps) | Markings across the road, and the carpool diamond | There are four kinds of crosswalk |
| 6 of 6 (3 steps) | Each group side by side | |

## Where the sizes come from

The federal standard: the Manual on Uniform Traffic Control Devices (MUTCD), 11th Edition, December 2023, [Part 3](https://mutcd.fhwa.dot.gov/pdfs/11th_Edition/part3.pdf), read on 2026-12-30. The sizes, their limits and their sections are in `fcn_HandTrace_standardMarkings`, the only list of them in this repo.

- The standard has two strengths: "Standard" (must) and "Guidance" (should). **The lengths of broken and dotted lines are Guidance.** For broken lines it also accepts other lengths in a similar ratio, so a program should take 10 ft and 30 ft as a first guess, not as a rule.
- A normal line may be 4 to 6 inches wide.
- Each state adopts the manual with its own changes. None of those were checked.

## What changed from the earlier pictures

Four of the 14 earlier pictures did not match the standard:

| Earlier picture | What the standard says |
|---|---|
| Single solid yellow, between opposing traffic | Not allowed as a center line on a two-way road (3B.01). It is the left edge line of a one-way road, a ramp or a divided highway (3B.09) |
| Double dashed yellow, "passing allowed both ways" | It marks the edges of a reversible lane (3B.04). A single broken line allows passing both ways |
| Double dashed white | Not found in Part 3. The nearest is a wide broken line on each side of a buffer beside a carpool lane (Figure 3E-2) |
| Solid and dashed white | Not found in Part 3 |

"Not found" means not found in the sections read: 3A, 3B, 3C and 3E, most pages but not every one. State rules and older roads may still have such lines. The list of features to trace keeps its entries for them.

## What is still missing

Markings of the standard that the demo does not draw yet:

- **On highways:** lane-use, wrong-way and lane-reduction arrows; words (ONLY, route shields); diagonal lines in medians and shoulders; lane-reduction tapers; raised pavement markers.
- **On streets and in lots:** two-way left-turn arrows, parking spaces, do-not-block boxes, speed-hump and speed-reduction markings, curb paint, roundabouts.
- **In other parts of the manual:** bicycle lanes (Part 9) and railroad crossings (Part 8). These parts were not read.
- **Outside the United States:** nothing yet.

The list of features to trace, `Data/MenuCategories.txt`, has no entry of its own for two lines in the demo: the wide dotted and the wide broken white line. It does not tell edge lines from lane lines, or the four crosswalks from each other.

## The last panel

![The last step of the demo: the seven markings across the road, seen from the road](../Images/DemoExplanation_laneMarkings_lastPanel.png)

## Try this

- Get the sizes of one marking:
  ```
  marking = fcn_HandTrace_standardMarkings(Names={'Broken yellow'})
  ```
- Add a marking: add an entry to the list in `fcn_HandTrace_standardMarkings`; the demo shows it by itself.

## Where it is tested

`Functions/script_test_fcn_HandTrace_standardMarkings.m`: the shapes have the sizes listed (20001, 20003), the sizes are within the limits of the standard (20002), and every menu entry named exists (20005). That the list copies the standard correctly was checked by reading, not by a test.
