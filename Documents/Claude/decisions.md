# Decisions: HandTrace
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-27 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

*D002 to D005: Sean's answers were given in the Kit's chat (2026-12-27, 4:22 to 4:26 AM) and passed on by the Kit's session at 4:26 AM; they are the Kit's wording, not Sean's own.*

## D002 · 2026-12-27 04:26 ET · Sean Brennan (relayed by the Kit, its Q372)
Both draft goals of this repo stand (G1, G2).  ← Q001
Why: not given.
Affects: work_queue.md, Goals.

## D003 · 2026-12-27 04:26 ET · Sean Brennan (relayed by the Kit, its Q377)
Traced points are latitude, longitude, in degrees. The file format stays as it is until RepoCensus says who reads the files.  ← Q002 (first half)
Why: not given.
Affects: W010, saved trace files, CLAUDE.md (Conventions).

## D004 · 2026-12-27 04:26 ET · Sean Brennan (relayed by the Kit, its Q378)
Retire `fcn_HandTrace_traceEachCategory`: it and its test move to a `DEPRECATED` folder; the category lists serve the menu tool only.  ← Q003
Why: not given.
Affects: W004.

## D005 · 2026-12-27 04:26 ET · the Kit's default, told to Sean (relayed by the Kit)
Look at the sizes of the variables inside the five very small trace files and report; restore nothing yet.  ← Q004
Why: whether they were emptied on purpose is not known.
Affects: W009.

*D006 and D007: Sean's answers in the Kit's chat (2026-12-27, about 4:39 AM), passed on by the Kit's session, in its wording.*

## D006 · 2026-12-27 04:39 ET (about) · Sean Brennan (relayed by the Kit, its Q386)
Remove the five empty trace files; the `_OLD` files stay, under their names.  ← Q005
Why: not given.
Affects: W009, Data/, script_demo_HandTrace.m.

## D007 · 2026-12-27 04:39 ET (about) · Sean Brennan (relayed by the Kit, its Q387)
Remove the two BreakDataIntoLaps zips in `Releases/` and the BreakDataIntoLaps release checklist in `Documents/`.  ← Q006
Why: not given.
Affects: W007.

## D008 · 2026-12-27 04:58 ET (about) · Sean Brennan (relayed by the Kit, its Q391)
Add the region `Regions_Paved_Intersection`, a patch, to the feature list.  ← Q007
Why: not given.
Affects: Data/MenuCategories.txt and the menu tool's test.

## D009 · 2026-12-27 05:00 ET (about) · Sean Brennan (relayed by the Kit, its Q392 and Q393)
The move to the lab's template needs no yes for each change list. The main demo and demo scripts get the template's names and form; names, inputs and results of library functions stay. Code zips and stray system files may be removed after a check; any other removal, and any renamed function, waits for Sean.  ← Q008 (its template part)
Why: not given.
Affects: W013. Claude read it as the template's form for every demo in the menu, so the two live tools stay out of the menu. Not taken from it: the change to CLAUDE.md and the library download, which wait for Sean's own yes (Q009).

## D010 · 2026-12-30 15:25 ET · Claude (Sean may change it)
The two live tools are functions, not demo scripts: `script_demo_HandTrace_traceOnMap` is now `fcn_HandTrace_openTracingMap`, and `script_demo_HandTrace_traceLines` is now `fcn_HandTrace_traceLines`, each with a test. Neither was ever on `main` or released, so no caller breaks.
Why: the template allows only panel demos in `DemoScripts/`, and the main demo's TO-DO of 2026-02-17 asked for the second one as a function.
Affects: W014, README.md, Data/README_DATA.md, T001.

## D011 · 2026-12-30 15:04 ET (about) · Sean Brennan (relayed by the Kit, its Q428)
HandTrace's agent may run the repo's installer once, hidden, after writing down the installed versions and checking that nothing in `Utilities/` was changed by hand; a changed file means stop and tell the Kit.  ← Q009 (the installer half)
Why: not given.
Affects: W013. One changed file was found, so the installer has not run (Q010).

## D012 · 2026-12-30 15:43 ET (about) · Sean Brennan (relayed by the Kit, its Q429)
The installer may run once although it deletes the hand-changed `fcn_plotRoad_plotLL.m`; the kept copy stays, and the PlotRoad repo is told by a request.  ← Q010
Why: not given.
Affects: W013, W015. Done the same day, about 4:33 PM.

## D013 · 2026-12-30 22:06 ET · Sean Brennan (in this repo's own chat)
No release yet: "Functions as they exist now are not usable enough to release yet. Much more refinement is needed". Before a release, "there should be no open items (W items, T items, Q items, cards, etc.)". Demo 1: the examples visually correct, from the federal standards, bird's-eye and perspective side by side. Demo 2 must not imply that its two areas are complete. Demo 3: "let's pull this demo item off the main menu until the build-out is more complete." `fcn_HandTrace_openTracingMap`: "too clunky and not automated enough to use quickly".  ← T001
Why: Sean tried the demos and the live map.
Affects: T001 closed, the release request of 16:55 withdrawn, W017 to W020, L001.

*D014 and D015: Sean's answers in the Kit's chat, given between 4:56 PM and 10:42 PM on 2026-12-30, passed on by the Kit's session.*

## D014 · 2026-12-30 (time not known) · Sean Brennan (relayed by the Kit, its Q430)
A clean installation may be tried in a copy of HandTrace in a new empty folder in `Project_HandTrace\scratch`, hidden, at most three runs; it may download the listed ivsg-psu libraries, nothing else.  ← Q011
Why: not given.
Affects: W016. Not run yet: it was asked for the release that D013 withdrew, and the code will change before the next one.

## D015 · 2026-12-30 (time not known) · Sean Brennan (relayed by the Kit, its Q431)
PathClassLibrary stays in `dependencies.json`: "many of the tools that need to be developed immediately within the library are likely going to need Path functions. [...] Let's get to where the functions are working and then refine the dependencies."  ← Q011
Why: as quoted.
Affects: W016. The release check's warning about it is accepted.

## D016 · 2026-12-31 08:12 ET · Sean Brennan (in this repo's own chat)
The purpose, direction and order of work of this repo, in Sean's words (the README's "About The Project" is written from them):  ← Q012

> As the name implies, the purpose of this repo is to assist the user, given an overhead geoplot of an area, in labeling the area for use in vehicle automation, perception, path planning, and task management functions that are outside this repo. The output of this repo is intended to be either a fully- or partially-labeled environment that can be digested and used by other repos. The labeling is called "hand" labeling right now, becasue that is how it started, but it is a goal to move this repo toward the use of automated or user-assistive toolsets such as image processing to automatically find similar regions to a user's click, simple vehicle motion modeling to automatically ID 1-lane versus 2-lane verses 3-lane (etc) areas, and even possibly association of data here to OSM and aerial lidar data. Generally, the data sources allowed here are all "non vehicle" map sources, representative of what a vehicle might have available before entering an environment. Intentionally excluded in this hand-labeling detail would be, for example, objects (even if they appear in imagery) that are clearly semi-static, e.g. parked vehicles. Example use cases:
>
> * Combining this repos labeling with vehicle-based LIDAR information for alignment between the two, map change detection, identifying occluding elements such as parked vehicles, identifying likely objects that are in the LIDAR view but not in the map view, etc.
> * Using the outputs here to build and test HD map building algorithms
> * Generating keep-out or keep-in zones for robotic systems
>
> Where we are at now:
> The primary issue with the user interface is the management of workflow and complexity. The menu-driven process requires repeated navigation and clicking, and this takes time from the user, hides the assumed workflow, creates a cluttered menu system, and also enables the user to skip important steps to focus on minor ones, without any clear guidance.
>
> Sean would like a clear methodology to be shown to the user that guides the user in defining a region. Sean's current thinking is to follow the general design flow of the HD map specification given by ASAM OpenDrive (https://www.asam.net/fileadmin/Standards/OpenDRIVE/ASAM_OpenDRIVE_BS_V1-7-0.html). This would present, in order:
>
> * Defining the bounding box that contains the area being labeled; this is used for quick searching later
> * Defining a polytope bound around the area being labeled, that is more exact; this is used for showing, after a search has been conducted, exact boundaries of labeled elements
> * Defining common / likely travel paths through the environment; this is used to define the centerline reference (next bullets), the network connection graph, locations of likely intersection / junction start/end locations (some tools to aid in this are in the Path library),
> * Defining road / lane reference lines that use smooth geometric descriptors (straights, arcs, spirals, cubic curves, etc.)
> * etc.
>
> Rather than solve each bullet one-by-one, Sean thinks the "layout" issue is most pressing, and needs to answer the following question: how do we guide the user most clearly, simply, and quickly through a series of labeling steps, without having them get lost in huge numbers of details, and yet providing the details as needed and when needed? The menu system was a starting idea but clearly wasn't working. We need to think of other options, and that could be a good goal for today - to mock up perhaps 5 to 10 different ideas, refine the ideas, and build some of them out.
>
> Of note: our first goal should be to generate a simple, working, end-to-end GUI interface. Later, once this is done, we can start adding automated features. If some features are extremely easy to build - for example, automatic detection of lane markings all at once - we might add these. But we do not want to get distracted by side tool building if the overall GUI flow isn't working yet.
>
> Claude should do a Think session once the context here is more clear, soon but perhaps not now, and definitely not before asking a lot of questions

Why: as quoted.
Affects: README.md, W017, W020, W021. Q012 is closed: neither of its two options comes first; the layout does.

## D017 · 2026-12-31, between 08:12 and 08:19 ET · Sean Brennan (in this repo's own chat)
Who the first version is for: "C [Sean or a researcher] is a rare case overall, but likely first case due to development. B [a trained lab member] is the most common likely case. A [a new student] is the target case - if it works for A, then it is a very good result and can engage a large number of students at once."  ← Q013
The areas, in a "crawl-walk-run approach":  ← Q014
1. "a simple road on or near the test track to start (because we can verify it quickly), no intersections. A problem with the test track: most simple road areas have no markings (this is intentional). So a public road nearby the track may be necessary."
2. "a simple intersection on or near the test track"
3. "the test track"
4. "the Reber parking lot"
5. "a short interstate area near the track, no junctions"
6. "an interstate with a junction"
7. "an urban or arterial signalized intersection with multiple lanes (this is likely the hardest case)"

What the GUI is built on (MATLAB app window, MATLAB with two windows, or a web page): decide after the mock-ups.  ← Q015
Why: as quoted.
Affects: README.md, W021.

## D018 · 2026-12-31, between 08:20 and 08:25 ET · Sean Brennan (in this repo's own chat)
Order of steps: locked by need, that is, a step opens only when the steps it depends on are done; independent steps are free.  ← Q016
Several roads: "Sean is leaning toward A [the whole-area steps first, then one road at a time], but thinks C [the user picks any open step] should be allowed. In other words: we can set up the process and progression to guide user toward option A, but the user could be allowed option C."  ← Q017
Details of the first version: "Please read the ASAM OpenDrive link first - this will answer the question better than asking Sean, since there are many layers beneath reference lines where this question will reappear over/over without reading the doc first."  ← Q018
Why: as quoted.
Affects: W021, Documents/Documentation_HandTrace_guidedLabeling.md (what the standard says, and the steps proposed from it).

## D019 · 2026-12-31, between 08:27 and 08:33 ET · Sean Brennan (in this repo's own chat)
Saved form: a MATLAB file built in the same layers as OpenDRIVE; OpenDRIVE files (.xodr) later.  ← Q019
Mock-ups: all ideas as pictures first; the two or three that Sean picks are then made clickable.  ← Q021
Reference lines, a direction and not yet a decision:  ← Q020 "This may require a THINK session, but Sean's thoughts are to first ID probable travel areas and their likely allowances for lanes (this is particularly important for parking lots). Then, from these, ID probable lane areas. Then, using these, identify probable turning areas and junctions. One way to do "probable", run a simple kinematic simulation of a simple passenger vehicle using either parking lot maneuvers or a driver model, to ID likely paths that the vehicle would follow. Then, using path tool, ID where these simulated driving events tend to designate intersection/junction start/end locations, lane areas, etc. Once these "rough" concepts are found, then associate road reference line with these that enforce smoothness."
Why: as quoted.
Affects: W021, Documents/Documentation_HandTrace_guidedLabeling.md, sections 4 and 6.

## D020 · 2026-12-31 08:37 ET · Sean Brennan (in this repo's own chat)
On Claude's sentence "On a marked road, the paint decides": "let's be careful about this assumption. Sean's experience with vehicle automation is that sometimes the painted lines are not feasible for vehicle motion. It doesn't mean that they shouldn't be marked in a labeled map, but forcing vehicle motions onto the markings will not work in all cases. In other words: markings are strong suggestions, but cannot be treated as requirements because markings themselves sometimes are in error."
Why: as quoted.
Affects: README.md ("What Is Labeled, and What Is Not"), W021, W020, Documents/Documentation_HandTrace_guidedLabeling.md, sections 2, 3 and 6.
