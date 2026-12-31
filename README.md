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
    The purpose of FeatureExtraction_LaneBoundary_HandTrace is to manually trace and extract lane boundary geometries from a reference map or test track environment in order to generate structured lane marking data for simulation, visualization, and validation purposes.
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

This code lets a person trace lane markings on a satellite map very quickly, by clicking points on the map in MATLAB. Other road features can be traced the same way: parking spaces, regions, barriers, signs, zones and more. The traces can be saved, loaded again later, and corrected. So far, tracing has started at the Penn State test track and the Reber parking lot; neither is complete. Those traces are in the Data folder.

* Inputs:
  * a list of the features to trace, one per line, which becomes the menus of the map figure
  * the points clicked on the map
* Outputs
  * MAT files in the Data folder. Each trace is an N x 2 array of points, latitude then longitude, in degrees; a row of NaN values separates one line from the next

<a href="#featureextraction_laneboundary_handtrace">Back to top</a>

***

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run MATLAB R2025b or later: this is the release the code is tested on. Filled areas on a map also need the Mapping Toolbox.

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

Still to come before it: a faster way to trace (Documents/Documentation_HandTrace_fasterTracing.md).

Trace road features on a satellite map from menus, save the traces, and get all of them back when loading.

What's new:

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
