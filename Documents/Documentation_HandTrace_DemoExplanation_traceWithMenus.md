# Demo: how to trace a parking lot with the menus

*A draft: script `Drafts/script_demo_HandTrace_traceWithMenus.m`; it shows how to use `fcn_HandTrace_createMenusFromFile`. Not in the menu of `script_demo_HandTrace` for now: the tracing tool it teaches is still changing.*

## How to run it

After `script_demo_HandTrace` has run once (it sets the path), type, from the repo root:
```
addpath('Drafts'); script_demo_HandTrace_traceWithMenus
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_HandTrace_traceWithMenus
```
The clicks are prepared in advance, so nothing needs to be clicked. To trace on a live map afterward:
```
fcn_HandTrace_openTracingMap
```
Latitudes and longitudes are in degrees.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: trace the outline of a parking lot, and keep it in a file | |
| 2 of 6 | One line of `Data/MenuCategories.txt`, and what its five parts mean | The underscores in the name make the menu levels |
| 3 of 6 (3 steps) | Which menu items to choose | A menu's entries are hidden until its "Show Category" is chosen |
| 4 of 6 (4 steps) | Four clicks on the map | Each click is one latitude and one longitude |
| 5 of 6 | Enter ends the trace | The type `patch` closes the outline and fills it |
| 6 of 6 | The finished trace, beside its points | The menu "Data" saves all traces in one file, and loads them again |

## The idea

The menus are made from a text file, so a new kind of feature is one new line, not new code. The call:
```
figHandle = figure(1);
fcn_plotRoad_plotLL([],[],figHandle);  % a satellite map
fcn_HandTrace_createMenusFromFile(fullfile('Data','MenuCategories.txt'), figHandle);
```

## The last panel

![The last panel of the demo: the outline of the parking lot on the left, and its four points on the right](../Images/DemoExplanation_traceWithMenus_lastPanel.png)

*(Made without the internet and without a screen, so without the satellite picture and the fill.)*

## Try this

- Change `entryName` at the top of the script to `Regions_Paved_Intersection`: the menus of panels 2 and 3 change with it.
- Run `fcn_HandTrace_openTracingMap` and trace the same parking lot by hand.

## Where it is tested

`Functions/script_test_fcn_HandTrace_createMenusFromFile.m`.
