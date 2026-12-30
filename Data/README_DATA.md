# README_DATA.md
Last update:  2026-12-30 by S. Brennan (drafted with Claude)

IVSG template: README_DATA v1.0 (2026-11-29)

## Description

This folder holds traces: lines and areas that a person clicked, point by point, on a satellite map with this repo's code, in 2026. It also holds the list of road features that can be traced. All points are rows of latitude, then longitude, in degrees; a row of NaN values separates one line from the next.

| File or folder | What it holds |
|---|---|
| `LTITestTrack/` | The Penn State test track, one file per kind of line, one variable per file, named like the start of the file |
| `Reber/` | The Reber parking lot at Penn State: lane boundaries, a centerline to drive, parking spaces |
| `40.79...N_77.86...W_..._20.000.mat` | Sessions saved with "Save Data" of the tracing menus: one variable, `menuStruct`. The name gives the map window: south, west, north, east, zoom level |
| `MenuCategories.txt` | The list of road features that become menus; its first lines explain the format |
| `AABBs_LocalRegion1.jpg`, `AABBs_LocalRegion2.jpg` | Pictures shown by the menu item "Show Examples" of the entry with that name |
| `answersSoFar_HandTrace_demo.mat` | Which demos were shown on this computer; made by the demo menu, not in git |

Files that end in `_OLD` are earlier traces. For the single white line, the dashed yellow line and the parking spots of the test track they are the only ones. `laneMarkings_doubleYellow_position_LTITestTrack_OLD.mat` holds no points.

---

## Getting Started

* To see the traces on a map: run `script_demo_HandTrace`, then demo 2 of its menu (`script_demo_HandTrace_savedTraces`).
* To make a new one: `fcn_HandTrace_traceLines` (one set of lines) or `fcn_HandTrace_openTracingMap` (menus for every kind of feature).

What to give `fcn_HandTrace_traceLines` to go on with each trace. The Reber lot is at `MapCenter=[40.793695 -77.864214], ZoomLevel=20`; the test track needs neither.

| File, in `Data/` | Variable |
|---|---|
| `Reber/parkingSpaces_ReberParkingLot.mat` | `parkingSpaces` |
| `Reber/laneBoundaries_ReberParkingLot.mat` | `boundariesReber` |
| `Reber/centerline_ReberParkingLot.mat` | `centerlineReber` |
| `LTITestTrack/pavementBoundaries_LTITestTrack.mat` | `pavementBoundaries` |
| `LTITestTrack/laneMarkings_doubleYellow_position_LTITestTrack.mat` | `laneMarkings_doubleYellow_position` |
| `LTITestTrack/laneMarkings_doubleYellow_marking_LTITestTrack.mat` | `laneMarkings_doubleYellow_marking` |
| `LTITestTrack/laneMarkings_singleYellowDashed_LTITestTrack_OLD.mat` | `laneMarkings_singleYellowDashed` |
| `LTITestTrack/laneMarkings_singleWhite_LTITestTrack_OLD.mat` | `laneMarkings_singleWhite` |
| `LTITestTrack/parkingSpots_LTITestTrack_OLD.mat` | `parkingSpots` |
| `LTITestTrack/stopLines_LTITestTrack.mat` | `stopLines` |
| `LTITestTrack/obstacles_LTITestTrack.mat` | `obstacles` |
| `LTITestTrack/bridge_LTITestTrack.mat` | `bridge` |

Planned, not traced yet: Interstate 99 at Toftrees (`MapCenter=[40.820146 -77.894216], ZoomLevel=19.25`), and the road from Penn State to Pittsburgh (`MapCenter=[40.8182 -77.9344], ZoomLevel=17`).

### Dependencies

* None to load the files: they are plain MATLAB arrays. The saved sessions also hold menu items, so MATLAB may take a few seconds to load one.
