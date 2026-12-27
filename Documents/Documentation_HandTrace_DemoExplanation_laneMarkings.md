# Demo: the kinds of lane marking that can be traced

*Script `DemoScripts/script_demo_HandTrace_laneMarkings.m`; it shows the pictures in `Images/`. Menu option 1 of `script_demo_HandTrace`.*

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

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 5 | The goal: know the markings, so each is traced under its own name | |
| 2 of 5 | A road seen from above, with its yellow and white lines | Yellow: the traffic on the other side comes the other way. White: it goes the same way |
| 3 of 5 (5 steps) | The yellow markings, one per step | Solid or dashed says whether passing is allowed |
| 4 of 5 (9 steps) | The white markings, one per step | The last two, the stop line and the crosswalk, go across the road |
| 5 of 5 | All 14 pictures | In both colors, a dashed line may be crossed when it is safe |

## The idea

Each kind of marking is traced under its own name, so a program that reads the traces knows what each line means. The names are in `Data/MenuCategories.txt`, for example:
```
Stripes_Painted_WhiteSingleDashed, 0.7*[1 1 1], 5, notRequired, path
```

## The last panel

![The last panel of the demo: the 14 kinds of lane marking, 5 yellow and 9 white, each with its name](../Images/DemoExplanation_laneMarkings_lastPanel.png)

## Try this

- Add a marking: put its picture in `Images/`, and a row in `markingTable` at the top of the script.

## Where it is tested

This demo only shows pictures. The list of names is tested in `Functions/script_test_fcn_HandTrace_createMenusFromFile.m`, case 20003.
