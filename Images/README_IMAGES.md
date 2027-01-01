# README_IMAGES.md

IVSG template: README_IMAGES v1.2 (2026-12-16)

This folder keeps, for the long term, the images the repo's documentation uses: the README and the Markdown documents in `Documents/`. Nothing else goes here.

## What is here

- `solidSingleYellowLaneMarkings.png` and alike: one picture per kind of lane marking. Only the README shows them. They are not to scale; `script_demo_HandTrace_laneMarkings` draws its own.
- `TestTrack.png`: the picture at the top of the README.
- `DemoExplanation_<topic>_lastPanel.png`: the last panel of each demo, for its explanation file in `Documents/`.
- `interfaceMockups_<F or V number>_<what>.png`: the mock-ups of the guided interface, for `Documents/Documentation_HandTrace_interfaceMockups.md`.

- `GUIdesign_labelArea_firstRealRoad.png`: the first road labeled with fcn_HandTrace_labelArea, for its design file.

## What does not go here

Scratch pictures, pictures made for a review or a chat, test output, photos and other large files.

## Names: after the image's use, never a work item

- **For a document:** `<DocTopic>_<what>.<ext>`, where `<DocTopic>` is the document's name without `Documentation_HandTrace_`.
- **For the README:** named after the function or the marking it shows.
- **Never** a work-item number (W031, T002) in the name.

## Linking and size

Link an image by a relative path from the document, for example:

    ![The last panel](../Images/DemoExplanation_savedTraces_lastPanel.png)

Keep each image small and commit it with the document. Every file must stay under the repo's 20 MB limit. Rename an image with `git mv`, and update every link to it in the same commit.
