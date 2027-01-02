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

## D021 · 2026-12-31 08:57 ET · Sean Brennan (in this repo's own chat, Think session)
Sean's answers to Claude's numbered thoughts of 8:39 AM, in Sean's words. In short: travel first; the first question is where vehicles come in and go out; a task list or flowchart is the frame, and "wizards" are small helpers inside its tasks; the interview idea is dropped; "nothing there" must be very clear.  ← Q022

> For item 1 [order of work], each of these methods of starting first could work, and Sean chose travel first indeed because it seems simplest and most intuitive for a new student. The evidence-first approach was tested with a few students and it causes students to get caught up in labeling processes from the beginning and lose sight of the need to guide vehicle travel through an area.
>
> In section 2, Sean agrees that this should be the first question, namely where vehicles come in and out. The path library does indeed possibly help, but does require many simulations. As for item 2.3 [spread of many drives], the spread of many drives might naturally occur, especially near intersections, because there are going to be many curves that are followed by the vehicle. As well, we may simulate many different types of vehicles, such as short wheelbase, long wheelbase, and for some situations, even very large trucks and buses. And so the spread across many drives may become natural. as a function of vehicle-to-vehicle differences single vehicle differences in trajectory choices, and if necessary, even individual vehicle tracking error that can be added. The idea here is to generate a very well generalizable approach. The simpler alternative mentioned in the 2010 Carnegie Mellon paper does seem interesting. And could be worth a quick read. But given that it doesn't show feasibility of a turn, that already raises some big flags in Sean's thinking. Especially in a parking lot, not all maneuvers are possible. Even for a passenger vehicle. As well, there is a toolbox that exists to handle the simulations that's already been built. There was previous work that handled parking lot type maneuvers that could be extended into this application.
>
> For the layout ideas, the notion of having a wizard assistant is really promising, and aligns well with the notion of having advanced assistive functions that can be added later. Task list approach could also be helpful, but as noted, could become very pedantic and difficult to get through, causing users to give up partway through. This was a key problem in the previous menu system. Item 3.3 [grid of roads and steps] might be helpful, but Sean actually takes this as a potentially different idea, and that is having pre-built templates that the user can drop in place. This idea is already used, for example, in MATLAB's Roadrunner system. There's some definite advantages to that, especially in speed of use, but some disadvantages, particularly in that it eliminates situation-specific details almost by assumption. Item 3.4 [the map is the menu] is a nice idea. But looks a lot like 3.1 [wizard] with added guidance. And so it seems like 3.1 would need to be built first before we conceptualize 3.4. 3.5 as a tool button approach is okay, but Roadrunner was found to be particularly difficult to use for special situations that Sean's group has to encounter quite regularly, including construction environments, work zones, test tracks, and similar poorly structured areas. Item 3.6 [interview], I think, will not work, so let's just skip it. Item 3.7 [the tool proposes, the user corrects], again, looks a lot like the wizard method, and could be revisited once we build that out a bit more. And item 3.8 [travel along the road] is somewhat implied by the process itself, and could be a guiding principle for any of the methods here.
>
> The research in section 4 leads Sean to more strongly favor a task list type approach or some type of flowchart that the user works through. The notion of wizard in Sean's understanding is not one that operates across the entire process, but rather sub-functions that assist in reducing the tedium For example, one wizard type function would be identify all lane markings that have the same color as the one that was just clicked. This would be useful, for example, in parking lots to automatically create all the stripes at once. But Sean does not see a wizard that would be an end-to-end capable operation. Not at least without having most of the tasking steps first figured out by functions or so-called sub-wizards already.
>
> For item 5, going back, the checked again approach could be useful. Another item for 5.1 that we might need to consider is allowing several different labels of the same area to be merged. These are issues that I think we need to think about more once we have the process working. Item 5.2 with nothing there is particularly important. And needs to be very clearly brought out. Item 5.3, uncertainty, could be associated with statistics for each of the items or even location-based statistics. This is a particularly useful output of the simulated vehicle trajectories because areas where many trajectories are different from each other could also indicate likely uncertainty in that same area. The mock-ups could also be useful in 5.4, not just for judging, but also showing exemplar cases. In many cases, when Sean has worked with students, they don't really have a strong understanding of what a intermediate versus finished product looks like. And so having some way of a user being able to see this quickly might be very helpful, even as part of the labeling process.
>
> In area 6, when the paint was not drivable, it typically occurred at locations near junctions. Typical error cases were, for example, lane stripings extended out too far so that if a vehicle followed a strategy of avoiding crossing the lane striping, the vehicle would have a very sharp and possibly infeasible turn onto adjacent roads. Similar issues arise, for example, in labeling turn lanes, where following the turn lane curvature as painted is not actually feasible with a real vehicle. This becomes especially difficult when the vehicle sizes become larger, for example, buses and very large trucks. Other areas where the paint is not drivable would include, for example, work zones. These are special cases, but they are frequent enough that they need to be considered. When students were labeling before, they typically gave up after only 1 or 2 steps because they had difficulty labeling quickly all of the features at once. The process of clicking on individual markings, for example, is very tedious, and even after a few minutes, most users would give up. This is where assistive tools or wizards would be especially helpful. Item 6.3 on where do the vehicles come in and out would be a really good first question for any situation. And especially for a parking lot such as Reber.

Why: as quoted.
Affects: W021, README.md, Documents/Documentation_HandTrace_guidedLabeling.md.

## D022 · 2027-01-01 01:24 ET · Sean Brennan (in this repo's own chat, end of the Think session)
On Claude's numbered thoughts of 8:58 AM the day before. The flowchart is accepted as the starting point: "looks like a great starting point. Let's mock up some interfaces around this flowchart idea." The flowchart: (1) outline the area; (2) mark where vehicles come in and out, and where they can or cannot go; (3) travel paths; (4) split into roads and junctions; (5) for each road: lanes, then paint, then objects; (6) check. A user may stop after any box and still have a valid, partly labeled map.

- **Helpers:** at least one may belong in the first version, such as drawing one stall and letting the tool fill the row. "as we progress, we can identify where helpers may be deployed quickly or require a follow-up work item." "the user may be able to go back and refine items that were built by the helper."
- **Templates:** "might be a good start if refinement is easy."
- **Approach:** "it looks like having a usage-driven approach rather than a template or image processing approach might be better"; ideas may be borrowed from the Carnegie Mellon paper.
- **Vehicle types** (turning radii of the standard design vehicles): "is important and should be noted in the README or similar documentation for this repo."
- **Spread of drives:** group by entrance and exit first, "or even intermediate goal points would help."
- **Where vehicles can and cannot go** comes before any paint: "a very good point. And probably a very good first step." Which of the two to draw is the user's choice: "Sean can think of some cases where specifying where vehicles can go is easiest. For example, a simple road with a single lane. But there are other areas where specifying where vehicles cannot go is easier. For example, a large parking lot that is unmarked."
- **Paint and vehicle class:** "Sean agrees with having sublabels that indicate vehicle class."
- **"Totally agrees":** four states for every item (not looked at; looked, none; present; cannot see); each label keeps its author, date and source picture from the first day, so that merging is possible later; each task shows the same place as started, good enough and finished.
- **Work zones:** "they would be labeled with dates. Or kept as a separate layer. Or even serve as exemplar cases. Even if out of date. For vehicle testing. It is common for Sean to set up temporary work zones at the test track, for example, and use these for vehicle testing. This HandTrace approach might allow for these results to be saved consistently."
- **The simulation toolbox** is the VDClass repo; the parking maneuvers are in its `Functions/Parking` folder. Sean granted this session reading access to VDClass.

Why: as quoted.
Affects: W021, W023, README.md, Documents/Documentation_HandTrace_guidedLabeling.md.

## D023 · 2027-01-01 02:44 ET · Sean Brennan (in this repo's own chat)
Build layout F4 (one row per road) first, and get it working on real cases; F5 comes later, as a second view of the same tool for new students.  ← Q023 In Sean's words:

> of the different flowcharts, I like F4. And it's for the following reason. It allows us to create a scroll bar both vertically to scroll between roads and aisles and junctions, and a horizontal scroll bar that allows us to focus on similar steps. One of the things that Sean notices, particularly in F1 and F3, is that a large amount of the visual space is taken up by items that would often be completed. For F2, the visual usage area is quite large, but it's very difficult to paint multiple roads at the same time and it's highly likely that the labeling tools used for one road in terms of matching color space etc., are going to work exactly the same for another adjacent road. So having tools that can be applied to multiple roads or situations at the same time is likely to become very valuable. And F4 seems to support that pretty clearly. One thing that Sean likes about F6 is it implies a capability to move through a map without committing necessarily to a particular area. This is also likely to become a really useful feature because the steps of outlining an area, defining the in and out, then the paths, then the roads, this process can become agnostic to whether or not an entire road is included, a portion of a road, or many small stubs of several roads. This gives the user some flexibility in terms of moving through a map and defining areas quickly. In terms of the inside a step functionality, V1 is nice, but suggests arrows that designate in and out. That way the user can specify if a road is being reused as bidirectional which is common for parking lots. The stall helper for the parking lot is also very useful. And indeed, we may be able to go one step further because parking lot sizes are fairly standard. We could probably come up with a quick method that uses ransac or a hough transform to identify stalls automatically. In V3, Sean likes the idea of the shaded paths that each vehicle might follow and using this as inputs to subsequent tests areas that are not seen
>
> 4. Suggestions: Sean agrees with F4 as primary build but also agrees that F5 might be a good layout for new students. The idea of one tool with 2 views is nice.
>
> Let's start with F4, and get this working on some real cases before doing F5. The more we use this, the more we will learn.

Why: as quoted.
Affects: W021, W020, Documents/Documentation_HandTrace_interfaceMockups.md, Documents/Documentation_HandTrace_guidedLabeling.md.

## D024 · 2027-01-01, between 02:46 and 02:54 ET · Sean Brennan (in this repo's own chat)
The labeling tool is built in one MATLAB window.  ← Q024
It is tried first on the public road beside the test track.  ← Q025
Why: not given; both were Claude's recommendation.
Affects: W021, fcn_HandTrace_labelArea.

## D025 · 2027-01-01 20:16 ET · Sean Brennan (in this repo's own chat)
Labels follow the real paint, not the standard. Wizard tools are wanted now.  ← T002c In Sean's words:

> * An issue that Sean can see coming: when labeling a striped road, a question arises: should the label follow the paint (this would be Sean's choice), or should the label follow the standard? For example, in a dashed white lane, the dashes are supposed to be 10 ft long, 30 ft spacing between. But they might be 12 ft long, 20 ft between, and irregular. The labeling tool seems like it should find the ACTUAL markings, not the idealized. Unfortunately, ASAM OpenDrive seems to only save the idealized version, not where the true markings start/stop. So in a sense, this labeling tool would be more accurate representation than the OpenDrive version.
> * Several wizard tools would be very helpful already at this point, including:
>    * Automatic identification of paved region, guided by user clicks (e.g., the user clicks on pavement, and the selection is allowed to "spread" across image for pixels that have a given similarity. Suggest spread be based on HSV space, particularly the HS coordinate radius to whatever was clicked. The wizard should select a suggested radius based on what it observes as HS likely radius, based on click area.
>    * Automatic identification of the pavement markings: double yellows, solid whites, etc.
>    * Automatic identification of likely lane locations based on pavement markings and paved width.
>    * Automatic fitting of likely shoulder widths, based on vegetation.
>    * Possible automatic ID of poles?
>    * Once a section is fitted, a wizard tool could automatically extend the road in each direction as approved by user, until a junction is hit or fitting no longer works (line styles change, image quality degrades fit, etc.). User might guide this by approving, incrementally, the wizard's results.

Why: as quoted. Found by Claude afterwards: OpenDRIVE 1.7 can hold real markings, as `<explicit>` road marks (section 9.6.2).
Affects: W024, W026 to W029, Documents/Documentation_HandTrace_GUIdesign_labelArea.md.

## D026 · 2027-01-01 22:09 ET · Sean Brennan (in this repo's own chat)
Objects get sub-categories, fences first, with a field to type anything else; the pavement wizard is started.  ← T002d, Q030 In Sean's words:

> Dragging works now, need fences as an object type (see common types in attached, search results, as possible subcategories), need textbox entry for "other" to allow user-defined values. Goal in exposing fence types is that it changes sight lines for camera systems on the vehicle, and fencing types affect LIDAR returns as well. There are fences on each side of the test area that should be visible to LIDAR, for example, of "welded wire" type. There are fence posts for these. Also, we may need different post types: one of the posts is a telephone pole which is a very severe (fatal) crash hazard. The smaller fence posts are serious collision hazards, but not fatal, usually. So having sub-categories exposed for objects would be good.
>
> Please start the pavement wizard.

The attached list of fence types is in `fcn_HandTrace_objectKinds`. Changing the tool's file that evening: "Yes, all closed".  ← Q031
Why: as quoted.
Affects: W026, W030, fcn_HandTrace_labelArea, Documents/Documentation_HandTrace_GUIdesign_labelArea.md.

## D027 · 2027-01-02 08:47 ET · Sean Brennan (in this repo's own chat)
Each wizard fills named boxes, and says when. The labeling is drawn as a flowchart, with the wizards beside it, for review.  ← T002e In Sean's words:

> Sean's thinking: each wizard should be clearly seeking to enter all values for specific steps or specific values for specific entry boxes. And their entries need to be very clear, namely - at what point does the wizard transfer its output into the boxes? Sean's assumption on this fine pavement selection box is that it would automatically fill in something here - would this be the shoulder width? Not at all clear.
>
> It almost seems like the find pavement would be most useful in the panel 2 to define the entire paved surface. This would enable the following:
>
> * estimate the pavement not as an irregular boundary, but as polytope that is simplified (even rectangular) that skips over vehicles that may be in the image
> * estimate this polytope of pavement as the CAN go here value
> * estimate an approximate pavement center line
> * estimate the number of lanes that would fit side-by-side in that pavement width
> * estimate, for the lanes, the number of markings that would be needed and where they would likely fall
>
> If a tool existed to search/find for markings, it would be used here for transverse locations, type, and coloring, and even station start/end for each marking. Use this to generate an independent estimate of lane structure. If a nearby labeling of the same road exists, use this for an independent estimate of lane structure.
>
> * if independent estimates agree with feasible lane sizes from pavement step, estimate the probable in/out/where values, paths, and start/end of roads, paths, and even the lanes and paint.
>
> The objects are most difficult. Sean has noticed that it is possible to ID poles by their shadows, which might even approximate their height and thus type. This would be a different wizard.
>
> The above discussion suggests that we should probably think about the road labeling process as a flowchart. And then next to that flowchart, very clearly define the possibilities of wizards that can take data out of the flowchart or input data into the flowchart as side processes.

Why: as quoted; after "Find pavement" it was "very unclear what to do next".
Affects: W024, W027, W029, W031, W032, Documents/Documentation_HandTrace_wizardFlowchart.md.