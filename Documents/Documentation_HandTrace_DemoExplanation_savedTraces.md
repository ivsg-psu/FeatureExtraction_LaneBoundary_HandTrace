# Demo: the traces saved in this repo, on a map

*Script `DemoScripts/script_demo_HandTrace_savedTraces.m`; it shows the files in `Data/LTITestTrack/` and `Data/Reber/`. Menu option 2 of `script_demo_HandTrace`.*

**Both places are only started.** They show what a trace is, not a finished map: many markings of the test track and of the parking lot are not traced yet.

## How to run it

After `script_demo_HandTrace` has run once (it sets the path), type:
```
script_demo_HandTrace_savedTraces
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_HandTrace_savedTraces
```
The satellite pictures come from the internet. Without it, the traces are drawn on an empty map.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 5 | The goal: what has been traced so far, and where | |
| 2 of 5 | How many points each trace has | Curved lines need many points, straight ones few |
| 3 of 5 (8 steps) | The test track, one kind of line per step | The yellow line follows the middle of the oval |
| 4 of 5 (3 steps) | The Reber parking lot, one kind of line per step | The parking spaces are many short, separate lines in one file |
| 5 of 5 | Both places | 11 traces, 2713 points, all clicked by hand |

## The idea

A trace is a list of points, one per row: latitude, then longitude, in degrees. A row of `NaN` values means "lift the pen": the next point starts a new line. So one file can hold all the parking spaces of a lot.
```
loadedData = load(fullfile('Data','Reber','parkingSpaces_ReberParkingLot.mat'));
geoplot(loadedData.parkingSpaces(:,1), loadedData.parkingSpaces(:,2), 'LineWidth', 2);
geobasemap satellite
```

## The last panel

![The last panel of the demo: the traces of the test track on the left and of the Reber parking lot on the right, here without the satellite picture](../Images/DemoExplanation_savedTraces_lastPanel.png)

*(Made without the internet, so without the satellite picture.)*

## Try this

- Draw a trace that the demo leaves out, `laneMarkings_doubleYellow_marking_LTITestTrack.mat`: add a row for it to `traceTable` at the top of the script.
- Trace something new with `fcn_HandTrace_traceLines`, and add its file to `traceTable`.

## Where it is tested

The demo only draws files. Saving and loading traces is tested in `Functions/script_test_fcn_HandTrace_createMenusFromFile.m`, cases 20001 and 20002.
