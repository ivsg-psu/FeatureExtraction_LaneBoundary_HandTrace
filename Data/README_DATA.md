# README_DATA.md
Last update:  2026-12-27 by S. Brennan (drafted with Claude)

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
* To make a new one: `script_demo_HandTrace_traceLines` or `script_demo_HandTrace_traceOnMap`.

### Dependencies

* None to load the files: they are plain MATLAB arrays. The saved sessions also hold menu items, so MATLAB may take a few seconds to load one.
