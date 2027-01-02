# Design: the labeling flowchart and its wizards

**Status:** FOR REVIEW (2027-01-02), on Sean's request of that morning (D027). Only the parts marked "built" exist.

## Review now

1. Section 1: are these the right wizards, each beside the right step?
2. Section 2: is it clear what a wizard fills in, and when?
3. Section 3: Sean's idea of estimates that check each other.
4. Q036 and Q037, in "Open questions".

## 1. The flowchart

Left: the steps, with every box a person can fill in. Right: the wizards. An orange arrow means "fills in boxes of this step". A step can always be done by hand, without its wizard.

![The steps on the left, the wizards on the right](../Images/wizardFlowchart_steps.png)

**What moves:** the pavement wizard goes from "Lanes" to step 2. There it fills "CAN go here", and its edges, middle and width are kept for the later wizards.

| Wizard | Reads | Fills | State |
|---|---|---|---|
| WZ1 Pavement | clicks, picture, outline | 2: CAN go here | The pavement is found today; the simple shape is tested only (section 4) |
| WZ2 Ways in and out | CAN go here, outline | 2: In, Out, Both ways | Planned |
| WZ3 Paths | In and Out, CAN go here | 3: path lines | Planned; for lots and turns, with simulated vehicles (W023) |
| WZ4 Roads from paths | path lines | 4: roads, center lines | Built; fills at one press, without the card of section 2 |
| WZ5 Lanes | pavement width, painted lines, a road nearby | 5a: all five boxes | Today only the two shoulders ("Set shoulders") |
| WZ6 Painted lines | CAN go here, picture | 5b: place, kind, color, start and end | Planned (W024, W028) |
| WZ7 Usual lines | the five lane boxes | 5b: place, kind, color | Built; a guess that does not look at the picture; as WZ4, without the card |
| WZ8 Poles | shadows in the picture | 5c: place, kind | Planned (W029), section 5 |
| WZ9 Parking stalls | one stall, picture | 5c: a whole row | Planned (W025) |
| WZ10 Go on along the road | a finished road | 1 to 5b of the next piece | Planned (W027) |

## 2. One rule for every wizard

Today's "Find pavement" breaks this rule: it shows a pink area, and does not say that only the two shoulder boxes will change, and only after "Set shoulders".

1. **It says what it fills,** before it starts: the step, and the names of the boxes.
2. **It shows each box: the value now, and its own value.** Nothing has changed yet.
3. **One button, with the same words in every wizard, fills the boxes:** "Fill in these boxes". That is the only moment when values move.
4. **A filled value is marked "?"** until the step is "Done", and one Undo takes all of them back.
5. **It fills no other box,** and never replaces a value typed by a person without showing it in the list first.

![The card of a wizard, here for the lanes of Road 1](../Images/wizardFlowchart_card.png)

*A drawing, not the tool. The shoulder widths are those the present wizard gave for Road 1.*

## 3. Estimates that check each other

Sean's idea: the lanes are estimated in ways that do not know of each other. Only when they agree is a whole road proposed at once.

![From the pavement to a proposal for the whole road](../Images/wizardFlowchart_chain.png)

**Weakest points** (Claude's view):

- **Width alone often allows more than one answer.** The pavement beside the test track is 25 to 27.5 ft wide. Two lanes fit, with narrow shoulders; at 27.5 ft, three lanes of 9 ft would just fit too. So estimate A can rule answers out, but the paint has to choose. On a road without paint, such as most of the test track, a person has to choose.
- **A and B are not fully independent.** Both use the same picture, and the paint is only searched on the pavement found. If the pavement is wrong, both can be wrong in the same way. Estimate C is a check from outside, if that piece was checked by a person.
- **Neither tells the direction of travel by itself.** A yellow line between lanes means opposite directions. Without one, the wizard has to ask.

**What would show that it does not work:** pieces where A and B agree, but a person corrects the result. So the tool should record each correction of a filled value; counting them on the first places answers the question.

## 4. A small test: does the pavement give a usable shape?

Run on 2027-01-02, on a copy of Sean's labels: Sean's six clicks and two outlines, no center line. Straight edges were fitted so that gaps do not pull them.

![Left: the pavement as found today. Right: the simple shape and its middle](../Images/wizardFlowchart_pavementToShape.png)

| | Northern outline | Southern outline |
|---|---|---|
| Length of the piece | 63 m | 55 m |
| Width of the simple shape | 25.1 to 26.2 ft | 26.2 to 27.5 ft |
| Median distance of the found edges from the straight ones | 0.05 and 0.06 m | 0.03 and 0.05 m |
| Middle of the pavement to Sean's center line | 0.25 m on average, 0.32 m at most (Road 2) | 0.13 m on average, 0.22 m at most (Road 1) |

- The shape runs straight past the cars, as Sean asked.
- The middle of the pavement is a good first center line here. It is not the yellow line: that comes from the paint.
- **To fix when it is built:** the ends stand out a little past the outline, since the outline crosses the road at a slant. They have to be cut along it.
- **Not tried:** curves, junctions, parking lots. Four corners are enough only for a straight piece; a curve needs more, and a lot needs another method.

## 5. Poles from their shadows

Sean's idea. In one picture all shadows point the same way, and their length is the height of the pole times one number, the same for all (on flat ground). So:

- the direction helps to tell a shadow from other dark lines;
- the foot of the shadow is the place of the pole;
- one pole of known height gives the heights of all others, without the date or time of the picture;
- a telephone pole and a fence post differ so much in height that the kind could follow from it.

**Weakest point:** a fence post's shadow may be only a few pixels long (0.11 m each) and lie in grass. The telephone pole's shadow can be seen across the road in the picture of section 4. Small test first (W029): measure the shadows of the 12 poles Sean has placed.

## 6. What happens at the outline

Found by Sean: the pink area goes far past the outline, but the shoulders do not. Reason, in the code: the edges are only followed along the road's center line, so they end where it ends. The outline is not used at all. Which rule is wanted: Q036.

## Plan

Proposed order; each item is useful without the next ones:

1. W031: the card of section 2, and the pavement wizard in step 2 (WZ1). "Lanes" then takes the width from it.
2. W024: painted lines (WZ6).
3. W032: ways in and out, paths, lanes (WZ2, WZ3, WZ5), then the comparison of section 3.
4. W027: going on along the road (WZ10), which needs all of the above.
5. W029, W025: poles and stalls, each on its own.

## Tests for the user

(none yet)

## Open questions

- **Q036**: The pavement goes on past the outline. What should the pavement wizard do there? (A) Cut it at the outline, and say so. (B) Ask each time whether the outline should grow. (C) Keep all of it.
- **Q037**: May Claude build the wizards in the order under "Plan"? (A) Yes, in that order. (B) The painted lines first. (C) Change the flowchart first.

## Change log

- 2027-01-02, Claude: first version, from Sean's message of 8:47 AM (D027).
