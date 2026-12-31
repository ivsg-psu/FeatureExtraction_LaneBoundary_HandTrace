# Design: a faster way to trace

**Status:** DESIGN, a proposal by Claude, 2026-12-30. Nothing here is built. **On hold since 2026-12-31:** the layout of the whole workflow comes first (Documentation_HandTrace_guidedLabeling.md); the ideas here may serve inside it.

## Review now

- Nothing.

## 1. What it is for

Sean, 2026-12-30, after using `fcn_HandTrace_openTracingMap`: "It's too "clunky" and not automated enough to use quickly." The first release waits for a tool that is quick enough to use.

## 2. Why it is slow today

Read in `Functions/fcn_HandTrace_createMenusFromFile.m`, not timed with a person:

1. **Nine menu choices before the first point.** The 352 features are hidden at the start, in up to three levels. To trace one dashed white line for the first time, a person chooses: Stripes, Show Category; Stripes, Painted, Show Category; Stripes, Painted, WhiteSingleDashed, Edit.
2. **Every feature starts over.** After Enter, the next feature needs the menus again: three or four choices.
3. **All features look equally important.** A few markings make up most of a road, but the menus give a cart corral the same place as a lane line.
4. **Saving is by hand, through two windows.** Nothing is saved until then, so a crash loses the session.
5. **Every point is clicked.** The tool does not use what is known: a broken line repeats, a line is one width, and paint is brighter than the road.

## 3. The proposal, in steps

Each step is useful alone.

- **3.1 A panel of buttons beside the map.** About a dozen common markings as buttons, each with its own small picture (from `fcn_HandTrace_standardMarkings`); a search box for the other features; the last ones used at the top. One click instead of nine. The menus stay.
- **3.2 Keep tracing.** Enter ends one line and the next click starts another of the same kind. Another button, or a number key, switches the kind.
- **3.3 Save by itself.** Each finished line is saved at once, in a new file per session. At the next start, the tool offers to go on where the person stopped.
- **3.4 Use the standard.** The person clicks the two ends of a broken line; the tool draws the 10 ft and 30 ft pattern over the picture, and the person slides it into place. A lane line that does not fit the pattern stands out at once.
- **3.5 Find the paint.** The person clicks a few points along a line; the tool moves the trace to the nearest bright or yellow stripe in the picture. Later, the tool proposes whole lines, and the person accepts or rejects them.

## 4. What is uncertain

- **Weakest point, for 3.1 and 3.2:** the library that collects the clicks (GetUserInputPath) takes over the figure until Enter is pressed. Whether a button beside the map can end one trace and start the next was not tested. A prototype with two buttons would show it. If it fails, that library needs a change first.
- **Weakest point, for 3.5:** the picture may be too coarse. By calculation, at zoom 21 at Penn State one pixel is about 6 cm, so a 6-inch line is under 3 pixels wide, and at zoom 20 under 1.5. Whether the real picture is that sharp was not checked. A test on one saved test-track line would show it: how far is the brightest stripe from the hand trace? It is also open whether MATLAB gives the picture's pixels to a program, and whether the map's terms allow such use.

## 5. Plan

*Recommended:* 3.1, 3.2 and 3.3 together, starting with the two-button prototype. They remove most of the clicks and need no image work. Then 3.4, then the test for 3.5. The tracing demo (`script_demo_HandTrace_traceWithMenus`) returns to the menu once the tool settles.

How to tell that it worked: the same parking lot, traced with the old and the new tool, with the clicks and the minutes counted.

## Tests for the user

(none yet)

## Open questions

(none)

## Change log

- 2026-12-31, Sean: Q012 closed (D016). It asked what to build first: (A) the button panel with continuous tracing and automatic saving (3.1 to 3.3), or (B) finding the paint in the picture (3.5). Neither: the layout of the workflow comes first.
- 2026-12-30, Claude: first version, from Sean's review the same evening.

## Sources

- `Functions/fcn_HandTrace_createMenusFromFile.m`, `Functions/fcn_HandTrace_openTracingMap.m`, and the GetUserInputPath library (v2026_12_26).
- Pixel size of web maps: 156543 m x cos(latitude) / 2^zoom.
