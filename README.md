# FeatureExtraction_LaneBoundary_HandTrace

<!--
The following template is based on:
Best-README-Template
Search for this, and you will find!
>
<!-- PROJECT LOGO -->
<br />
<p align="center">
  <!-- <a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation">
    <img src="images/logo.png" alt="Logo" width="80" height="80">
  </a> -->

  <h2 align="center"> FeatureExtraction_LaneBoundary_HandTrace
  </h2>

  <pre align="center">
    <img src=".\Images\TestTrack.png" alt="the test track, with traced lines" width="960" height="540">
    <!--figcaption>Fig.1 - The typical progression of map generation.</figcaption -->
    <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

  <p align="center">
    The purpose of FeatureExtraction_LaneBoundary_HandTrace is to help a person label an area, given an overhead map picture of it, for use by vehicle automation, perception, path planning, and task management functions outside this repo.
    <br />
    <!-- a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation"><strong>Explore the docs »</strong></a>
    <br />
    <br />
    <a href="https://github.com/ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace/tree/main/Documents">View Demo</a>
    <a href="https://github.com/ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace/issues">Report Bug</a>
    <a href="https://github.com/ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace/issues">Request Feature</a>
  </p>
</p>

***

<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ol>
    <li>
      <a href="#about-the-project">About the Project</a>
      <ul>
        <li><a href="#what-the-labels-are-for">What the Labels Are For</a></li>
        <li><a href="#what-is-labeled-and-what-is-not">What Is Labeled, and What Is Not</a></li>
        <li><a href="#what-the-code-does-today">What the Code Does Today</a></li>
        <li><a href="#where-the-project-is-going">Where the Project Is Going</a></li>
      </ul>
    </li>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li><a href="structure">Repo Structure</a>
      <ul>
        <li><a href="#directories">Top-Level Directories</li>
        <li><a href="#dependencies">Dependencies</li>
      </ul>
    </li>
    <li><a href="#lane-marks">Lane Marks</li>
      <ul>
        <li><a href="#yellow-lane-marks"> Yellow Lane Marks</li>
        <ul>
          <li><a href="#solid-single-yellow-lane-mark"> Solid Single Yellow Lane Mark</li>
          <li><a href="#solid-double-yellow-lane-mark"> Solid Double Yellow Lane Mark</li>
          <li><a href="#dashed-single-yellow-lane-mark"> Dashed Single Yellow Lane Mark</li>
          <li><a href="#dashed-double-yellow-lane-mark"> Dashed Double Yellow Lane Mark</li>
          <li><a href="#solid-dashed-double-yellow-lane-mark"> Solid Dashed Double Yellow Lane Mark</li>
        </ul>
        <li><a href="#white-lane-marks"> White Lane Marks</li>
        <ul>
          <li><a href="#solid-single-white-lane-mark"> Solid Single White Lane Mark</li>
          <li><a href="#solid-double-white-lane-mark"> Solid Double White Lane Mark</li>
          <li><a href="#dashed-single-white-lane-mark"> Dashed Single White Lane Mark</li>
          <li><a href="#short-dashed-single-white-lane-mark"> Short Dashed Single White Lane Mark</li>
          <li><a href="#dotted-dashed-white-lane-mark"> Dotted Dashed White Lane Mark</li>
          <li><a href="#dashed-double-white-lane-mark"> Dashed Double White Lane Mark</li>
          <li><a href="#solid-dashed-double-white-lane-mark"> Solid Dashed Double White Lane Mark</li>
          <li><a href="#stop-line-white-lane-mark"> Stop Line White Lane Mark</li>
          <li><a href="#crosswalk-white-lane-mark"> Crosswalk White Lane Mark</li>
        </ul>
      </ul>
    <li><a href="#functions">Functions</li>
      <ul>
        <li><a href="#basic-support-functions">Basic Support Functions</li>
        <ul>
          <li><a href="#fcn_handtrace_createmenusfromfile">fcn_HandTrace_createMenusFromFile - makes the menus used to trace, save and load each kind of road feature</li>
        </ul>
      </ul>
    <li><a href="#usage">Usage</a></li>
     <ul>
     <li><a href="#general-usage">General Usage</li>
     <li><a href="#examples">Examples</li>
     </ul>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
  </ol>
</details>

***

<!-- ABOUT THE PROJECT -->
## About The Project

<!--[![Product Name Screen Shot][product-screenshot]](https://example.com)-->

This repo assists a person in labeling an area, given an overhead map picture of it. The output is a fully or partially labeled environment that other repos can read and use.

The labeling is called "hand" labeling because that is how it started. The goal is to move toward automated tools, and tools that assist the user (see [Where the Project Is Going](#where-the-project-is-going)).

### What the Labels Are For

Vehicle automation, perception, path planning, and task management functions, all of them outside this repo. Examples:

* Combining the labels with LIDAR data measured from a vehicle: to align the two, to detect changes in the map, to identify objects that block the view (such as parked vehicles), and to identify likely objects that are in the LIDAR view but not in the map view.
* Building and testing algorithms that make HD maps.
* Generating keep-out or keep-in zones for robotic systems.

### What Is Labeled, and What Is Not

* The sources allowed here are all "non-vehicle" map sources, such as aerial pictures. They represent what a vehicle might have available before it enters an environment.
* Objects that are clearly semi-static, such as parked vehicles, are left out on purpose, even if they appear in the picture.
* Painted markings are labeled where they are, even where a vehicle could not follow them. They are strong suggestions of where vehicles drive, not requirements: markings are sometimes in error, or not feasible for vehicle motion. So vehicle paths are never forced onto the markings. Where a marking cannot be followed by some vehicles, such as buses or large trucks, the label can say for which vehicle types (see [Vehicle Types](#vehicle-types)).
* Work zones are labeled, although they change: with their dates, or as a separate layer. Even an outdated work zone is useful as an example, and for testing vehicles at the test track.
* "Nothing there" is a label too. Each item is in one of four states: not looked at yet; looked, and there is none; present; or cannot be seen (for example, hidden by a tree).

### What the Code Does Today

This code lets a person trace lane markings on a satellite map, by clicking points on the map in MATLAB. Other road features can be traced the same way: parking spaces, regions, barriers, signs, zones and more. The traces can be saved, loaded again later, and corrected. So far, tracing has started at the Penn State test track and the Reber parking lot; neither is complete. Those traces are in the Data folder.

* Inputs:
  * a list of the features to trace, one per line, which becomes the menus of the map figure
  * the points clicked on the map
* Outputs
  * MAT files in the Data folder. Each trace is an N x 2 array of points, latitude then longitude, in degrees; a row of NaN values separates one line from the next

The main problem today is the workflow. The menus need repeated navigation and clicking, which takes time, hides the intended order of work, and clutters the screen. They also let a user skip important steps and work on minor ones, without any clear guidance.

### Where the Project Is Going

A first version of the interface works (fcn_HandTrace_labelArea) and is being tried on real places. The rest of this section is the plan.

**First, one simple, working interface from start to end.** It has to guide the user clearly, simply and quickly through a series of labeling steps, without the user getting lost in a huge number of details, and yet give the details when they are needed. Of six layouts, the one with a row of steps for each road is built first, because it lets the user do the same step for several roads at once. A second view, for new students, will show only the current step.

**The steps** form a short flowchart that the user works through. They follow the general design flow of the HD map specification [ASAM OpenDRIVE](https://www.asam.net/fileadmin/Standards/OpenDRIVE/ASAM_OpenDRIVE_BS_V1-7-0.html), and they start from how vehicles use the area, not from its paint: students who started with the paint got caught up in labeling and lost sight of how vehicles travel. In order:

1. Outline the area. A bounding box makes later searches quick; a polytope, which is more exact, shows the exact boundary of the labeled elements after a search.
2. Mark where vehicles come in and go out, and where they can, or cannot, go. The user chooses which of the two is easier to draw.
3. Find the common or likely travel paths through the area. They give the graph of how the network is connected, and where junctions likely start and end. The Path library has some tools for this.
4. Split the paths into roads and junctions.
5. For each road: its lanes, then its paint, then its objects. The road's reference line is a smooth geometric shape: straight lines, arcs, spirals, cubic curves, and so on.
6. Check the result: disagreements, items with nothing there, and items still open.

The user can stop after any step and still have a valid, partly labeled map.

Small helpers inside the steps take over repeated clicking, such as filling a row of parking stalls from the first one. The user can always go back and correct what a helper made.

**The users.** Most users will be trained lab members who label many areas. The target is a new student: if the interface works for a student who has never labeled a map, many students can take part at once.

**The areas,** from simple to hard:

1. A simple road on or near the test track, with no intersections. Most simple roads of the test track have no markings, on purpose, so a public road nearby may be needed.
2. A simple intersection on or near the test track.
3. The test track.
4. The Reber parking lot.
5. A short piece of interstate near the track, with no junctions.
6. An interstate with a junction.
7. An urban or arterial intersection with signals and several lanes. This is likely the hardest case.

**Later, tools that assist the user.** They come after the interface works from start to end, except for any that are extremely easy to build. Ideas:

* image processing that finds regions similar to the one the user clicked;
* simple models of vehicle motion that tell apart areas with one, two, three or more lanes;
* linking the labels to OpenStreetMap (OSM) and aerial LIDAR data.

#### Vehicle Types

Whether a path, a turn or a painted line can be driven depends on the vehicle. US road design has a standard set of "design vehicles" for this. Examples, as listed in the [Iowa DOT design manual, section 6A-2](https://ia.iowadot.gov/design/dmanual/06a-02.pdf) (from the 2011 AASHTO Green Book):

| Design vehicle | Minimum turning radius, at the center of the vehicle |
|---|---|
| Passenger car | 21 ft |
| School bus | 35 ft |
| Single-unit truck (SU-30) | 38 ft |
| Large semitrailer (WB-67) | 41 ft |

The radius alone is not enough for a semitrailer: its trailer also cuts the corner, which has to be simulated.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run MATLAB R2025b or later: this is the release the code is tested on. Filled areas on a map also need the Mapping Toolbox; finding pavement needs the Image Processing Toolbox too.

2. Clone the repo

   ```sh
   git clone https://github.com/ivsg-psu/featureextraction_laneboundary_handtrace
   ```

3. Run the main code in the root of the folder (script_demo_HandTrace.m), this will download the latest release of each required library, unzip it into a Utilities folder (.\Utilities), and update the MATLAB path to include the Utility locations. The first run needs an internet connection. On later runs, or offline, the newest release already in Utilities is used. To force a fresh install, delete the Utilities folder and run script_demo_HandTrace again.
4. Confirm it works! If the code works, script_demo_HandTrace runs without errors, then opens a menu of demos in its own window. Click a demo (or type its number) to watch it; the buttons along its bottom step back and forward, pause, and close. Close the menu with its cross button or q.
5. Trace something. After script_demo_HandTrace has run once, type fcn_HandTrace_openTracingMap for a live map with tracing menus, or use fcn_HandTrace_traceLines to trace one set of lines.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- STRUCTURE OF THE REPO -->
### Directories

The following are the top level directories within the repository:
<ul>
 <li>/Documents folder: Descriptions of the functionality and usage of the various MATLAB functions and scripts in the repository.</li>
 <li>/Data folder: The traces, such as those of the test track (LTITestTrack) and the Reber parking lot (Reber), and the list of features to trace (MenuCategories.txt). Described in Data/README_DATA.md.</li>
 <li>/DemoScripts folder: Demo scripts, named script_demo_HandTrace_(topic). They play by themselves, from the menu of script_demo_HandTrace; each has an explanation file, Documents/Documentation_HandTrace_DemoExplanation_(topic).md.</li>
 <li>/DEPRECATED folder: Older lists of features, kept for reference. It is not on the MATLAB path. (Retired code is in /Functions/DEPRECATED.)</li>
 <li>/Drafts folder: Unfinished demos, not in the menu and not on the MATLAB path.</li>
 <li>/Functions folder: The majority of the code for tracing is implemented in this directory. All functions as well as test scripts are provided.</li>
 <li>/Images folder: The pictures of lane marks shown below, and those of the demo explanations (see Images/README_IMAGES.md).</li>
 <li>/Installer folder: The installer that script_demo_HandTrace uses to download the dependencies. It is a verbatim copy from DebugTools.</li>
 <li>/Utilities folder: Dependencies that are utilized but not implemented in this repository are placed in the Utilities directory by the installer, one folder per library and release. Not part of the repo.</li>
</ul>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

### Dependencies

The libraries are listed in the file dependencies.json at the root of the repo.

* [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) - The DebugTools repo is used for the automated folder setup and for the installer itself. It is always installed first, so it is not in the list. The repo can be found at: <https://github.com/ivsg-psu/Errata_Tutorials_DebugTools>

* [PathPlanning_PathTools_GetUserInputPath](https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath) - the GetUserInputPath library collects the points that the user clicks, and draws the traces. The repo can be found at: <https://github.com/ivsg-psu/PathPlanning_PathTools_GetUserInputPath>

* [FieldDataCollection_VisualizingFieldData_PlotRoad](https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad) - the PlotRoad library draws the satellite map. The repo can be found at: <https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad>

* [PathPlanning_PathTools_PathClassLibrary](https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary) - the PathClassLibrary contains tools for working with paths, which GetUserInputPath uses. The repo can be found at: <https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary>

    The main script, script_demo_HandTrace, installs each of these in a folder called "Utilities" under the root folder.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- LANE MARKS DEFINITIONS -->
## Lane Marks

The pictures below show the kinds of lines; they are not to scale. The real sizes, from the US federal standard, are listed in fcn_HandTrace_standardMarkings and drawn to scale by the first demo of script_demo_HandTrace. For example, a dashed ("broken") line is 10 feet of paint, then 30 feet of gap.

### Yellow Lane Marks

#### Solid Single Yellow Lane Mark

A single solid yellow line marks the left edge of a one-way road, a ramp, or one side of a divided highway. The US federal standard does not allow it as the center line of a two-way road.

<pre align="center">
  <img src=".\Images\solidSingleYellowLaneMarkings.png" alt="solidSingleYellowLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.1 - Solid Single Yellow Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Solid Double Yellow Lane Mark

Double solid yellow lines separate opposing traffic and prohibit passing in both directions.

<pre align="center">
  <img src=".\Images\solidDoubleYellowLaneMarkings.png" alt="solidDoubleYellowLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.2 - Solid Double Yellow Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Dashed Single Yellow Lane Mark

A single dashed yellow line separates opposing traffic and allows passing when safe.

<pre align="center">
  <img src=".\Images\dashedSingleYellowLaneMarkings.png" alt="dashedSingleYellowLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.3 - Dashed Single Yellow Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Dashed Double Yellow Lane Mark

Double dashed yellow lines mark the edges of a reversible lane, whose direction changes with the time of day.

<pre align="center">
  <img src=".\Images\dashedDoubleYellowLaneMarkings.png" alt="dashedDoubleYellowLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.4 - Dashed Double Yellow Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Solid Dashed Double Yellow Lane Mark

A solid dashed double yellow line separates opposing traffic and allows passing only for vehicles on the dashed side.

<pre align="center">
  <img src=".\Images\solidDashedDoubleYellowLaneMarkings.png" alt="solidDashedDoubleYellowLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.5 - Solid Dashed Double Yellow Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

### White Lane Marks

#### Solid Single White Lane Mark

A single solid white line separates same-direction lanes or marks the road edge and discourages lane changes.

<pre align="center">
  <img src=".\Images\solidSingleWhiteLaneMarkings.png" alt="solidSingleWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.6 - Solid Single White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Solid Double White Lane Mark

Double solid white lines separate same-direction lanes and prohibit lane changes.

<pre align="center">
  <img src=".\Images\solidDoubleWhiteLaneMarkings.png" alt="solidDoubleWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.7 - Solid Double White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Dashed Single White Lane Mark

A single dashed white line separates same-direction lanes and allows lane changes when safe.

<pre align="center">
  <img src=".\Images\dashedSingleWhiteLaneMarkings.png" alt="dashedSingleWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.8 - Dashed Single White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Short Dashed White Lane Mark

Short dashed white lines separate same-direction lanes and are commonly used in merging or transition areas to indicate permitted lane changes.

<pre align="center">
  <img src=".\Images\shortDashedWhiteLaneMarkings.png" alt="shortDashedWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.9 - Short Dashed White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Dotted Dashed White Lane Mark

Dotted white lane markings indicate a special same-direction lane boundary, often used in merge, exit, or continuation zones where crossing is permitted under defined conditions.

<pre align="center">
  <img src=".\Images\dottedDashedWhiteLaneMarkings.png" alt="dottedDashedWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.10 - Dotted Dashed White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Dashed Double White Lane Mark

Double dashed white lines separate same-direction lanes and allow lane changes in both directions when safe. This line was not found in the US federal standard; it may exist under state rules.

<pre align="center">
  <img src=".\Images\dashedDoubleWhiteLaneMarkings.png" alt="dashedDoubleWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.11 - Dashed Double White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Solid Dashed Double White Lane Mark

A solid dashed double white line separates same-direction lanes and allows lane changes only from the dashed side. This line was not found in the US federal standard; it may exist under state rules.

<pre align="center">
  <img src=".\Images\solidDashedDoubleWhiteLaneMarkings.png" alt="solidDashedDoubleWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.12 - Solid Dashed Double White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Stop Line White Lane Mark

A solid white transverse line marking the required stopping position at intersections or signalized approaches.

<pre align="center">
  <img src=".\Images\stopLineWhiteLaneMarkings.png" alt="stopLineWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.13 - Stop Line White Lane Mark.</figcaption>
  <img src=".\Images\stopLineWhiteLaneMarkings2.png" alt="stopLineWhiteLaneMarkings2 picture" width="400" height="300">
  <figcaption>Fig.14 - Stop Line White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

#### Crosswalk White Lane Mark

White transverse or zebra markings indicating a designated pedestrian crossing area where vehicles must yield or stop.

<pre align="center">
  <img src=".\Images\crosswalkWhiteLaneMarkings.png" alt="crosswalkWhiteLaneMarkings picture" width="400" height="300">
  <figcaption>Fig.15 - Crosswalk White Lane Mark.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>


***

<!-- FUNCTION DEFINITIONS -->
## Functions

### Basic Support Functions

#### fcn_HandTrace_labelArea

fcn_HandTrace_labelArea opens the guided labeling tool, a first working version. One window holds the map, the current task, and one row of steps for each road: lanes, paint, objects. A step can be done for all roads at once, and every change is saved at once. It starts at the public road beside the test track, or anywhere else:

```sh
fcn_HandTrace_labelArea(MapCenter=[40.7937 -77.8642], ZoomLevel=19);
```

Its design and known limits are in Documents/Documentation_HandTrace_GUIdesign_labelArea.md.

#### fcn_HandTrace_emptyLabels, fcn_HandTrace_labelStatus, fcn_HandTrace_roadsFromPaths, fcn_HandTrace_laneLines

These four do the work behind it. fcn_HandTrace_roadsFromPaths turns the paths that vehicles take into roads: paths side by side become the lanes of one road. fcn_HandTrace_emptyLabels says what a saved set of labels looks like. fcn_HandTrace_labelStatus says which steps are done, open or locked, and what is missing. fcn_HandTrace_laneLines gives the lane borders of a road from its center line, with the paint that is usual there.

#### fcn_HandTrace_findPavement, fcn_HandTrace_pavementEdges, fcn_HandTrace_objectKinds

fcn_HandTrace_findPavement finds the paved region around one click per lane in the satellite picture, by similar color. fcn_HandTrace_pavementEdges measures from it how far the pavement goes on each side of a road. Both need the Image Processing Toolbox, and the first needs the internet. fcn_HandTrace_objectKinds lists the kinds of objects that can be labeled, such as the types of fences and poles.

#### fcn_HandTrace_createMenusFromFile

fcn_HandTrace_createMenusFromFile adds menus to a map figure, one for each feature in a text file. Each line of the file has five parts, separated by commas: the name, the color, the size, whether it is required, and the drawing type. Underscores in the name make submenus. For example:

```sh
Stripes_Painted_WhiteSingleSolid, 0.7*[1 1 1], 5, notRequired, path
```

The full list of features is in Data/MenuCategories.txt; lines that start with % are comments. The drawing types are: path, points, patch, aabb (a box), directedPath, directedPathTwoWay and oneSidedSegment.

In the figure, choose a menu and "Show Category", then an entry and "Edit", to click its points on the map. In the "Data" menu, "Save Data" keeps all the traces in one file, and "Load Data" brings them back.

#### fcn_HandTrace_openTracingMap

fcn_HandTrace_openTracingMap opens a satellite map with these menus, ready to trace:

```sh
fcn_HandTrace_openTracingMap(MapCenter=[40.8637 -77.8345], ZoomLevel=16.5);
```

#### fcn_HandTrace_traceLines

fcn_HandTrace_traceLines traces one set of lines on a satellite map, starting from the points traced earlier, if there are any. The result goes into a new file with the date and time in its name, so an earlier trace is never overwritten. Data/README_DATA.md lists the files and variables to give it. For example:

```sh
fcn_HandTrace_traceLines(fullfile('Data','LTITestTrack','stopLines_LTITestTrack.mat'), 'stopLines');
```

#### fcn_HandTrace_standardMarkings

fcn_HandTrace_standardMarkings lists the pavement markings of US roads, with their sizes, the limits and section of the federal standard, and their shapes to scale, in feet. For example:

```sh
marking = fcn_HandTrace_standardMarkings(Names={'Broken yellow'})
```

#### fcn_HandTrace_demoPanels, fcn_HandTrace_demoMenu, fcn_HandTrace_demoIcon

These three play the demos: the panels with their buttons, the menu of demos, and the icons on the buttons. They are copies from [Errata_MATLAB_Templates](https://github.com/ivsg-psu/Errata_MATLAB_Templates), renamed.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- USAGE EXAMPLES -->
## Usage
<!-- Use this space to show useful examples of how a project can be used.
Additional screenshots, code examples and demos work well in this space. You may
also link to more resources. -->

### General Usage

Each of the functions has an associated test script, using the convention

```sh
script_test_fcn_fcnname
```

where fcnname is the function name as listed above.

As well, each of the functions includes a well-documented header that explains inputs and outputs. These are supported by MATLAB's help style so that one can type:

```sh
help fcn_fcnname
```

for any function to view function details.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

### Examples

1. Run the main script to set up the workspace and open the menu of demos:

   ```sh
   script_demo_HandTrace
   ```

    The demos show the kinds of pavement markings, to scale, and the traces started so far.

2. After running the main script to define the included directories for utility functions, one can then navigate to the Functions directory and run any of the functions or scripts there as well. All functions for this library are found in the Functions sub-folder, and each has an associated test script. Run any of the various test scripts; each can work as a stand-alone script.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

## Release notes

Releases are listed newest first. This code is still in development (alpha testing).

### Next release (the first; not released yet)

Still to come before it: an interface that guides the user from start to end (see [Where the Project Is Going](#where-the-project-is-going)).

Trace road features on a satellite map from menus, save the traces, and get all of them back when loading.

What's new:

* **Guided labeling, a first version.** fcn_HandTrace_labelArea leads from the outline of an area to the lanes, paint and objects of each road, in one window.
* **Live tracing in one command.** fcn_HandTrace_openTracingMap opens a satellite map with the tracing menus. fcn_HandTrace_traceLines traces one set of lines and saves it in a new file, never over an earlier one.
* **One list of road features,** Data/MenuCategories.txt, with 352 features, paved intersections included.
* **Two demos that play by themselves,** in a menu that script_demo_HandTrace opens: the pavement markings of US roads, and the traces started so far.
* **Markings to scale.** fcn_HandTrace_standardMarkings lists 23 US pavement markings with the sizes of the federal standard (MUTCD, 11th Edition).
* **Standard install.** The libraries are listed in dependencies.json, and script_demo_HandTrace installs their latest releases.

Fixed, compared with the code before this release:

* **Load Data brings back every trace.** Before, only the entries directly under a top menu came back.
* **Every drawing type can be edited, shown, saved and loaded.** Before, editing a patch or a two-way directed path stopped with an error.
* **The menus use their own figure.** With two maps open, a trace could be drawn in the wrong one.
* **The menus say what is shown,** also after loading, and hiding a menu hides everything in it.
* **The menus open in an empty figure.** With the released PlotRoad library, fcn_HandTrace_createMenusFromFile stopped with an error unless the figure held a map already.

Known limits:

* A directedPathTwoWay entry is drawn like a one-way path, since the drawing library has no two-way type.
* Filled areas on a map need the Mapping Toolbox.

What may break:

* fcn_HandTrace_traceEachCategory is retired. It is kept in Functions/DEPRECATED and no longer maintained; use fcn_HandTrace_openTracingMap.
* Five trace files that held no points were removed from the Data folder. Data/README_DATA.md lists the files that hold the traces.
* The format of the saved files is unchanged: each trace is N x 2, latitude then longitude, in degrees.

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- CONTACT -->
## Contact

Sean Brennan - [sbrennan@psu.edu](sbrennan@psu.edu)

Project Link: [https://github.com/ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace](https://github.com/ivsg-psu/FeatureExtraction_LaneBoundary_HandTrace)

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->
