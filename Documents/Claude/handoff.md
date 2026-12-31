# Handoff — 2026-12-30 22:43 ET
Was doing: Sean's review of the demos and the live map (D013). The release request is withdrawn. Demo 1 redrawn to the federal standard, demo 2 reworded, demo 3 off the menu: tested and committed.
Files touched (uncommitted): none of Claude's after the last commit (see git log). In Data/, a session file made on 2026-12-30 (40.79379134N_..._21.000.mat) is not Claude's and is left uncommitted.
Running now: nothing
Next step: on Sean's answer to Q012: A) a two-button prototype beside the map, B) a sharpness test on one saved test-track line. Without an answer: W018 (missing US markings).
Open questions: Q012 (Documents/Documentation_HandTrace_fasterTracing.md); Q009 (CLAUDE.md, needs Sean's yes in this chat)
Waiting on the user: Q012, Q009
Gotchas found this session: CLAUDE.md is out of date in the places listed under W012, and now also lacks fcn_HandTrace_standardMarkings: trust the work queue over it. The federal PDF: Claude's Read tool may not open the saved copy; the built-in browser shows it at ...part3.pdf?v=N#page=N&zoom=80 (screenshots only). Hidden runs: no map pictures (stand-ins), and filled areas on a map are never drawn. Do not start MATLAB in the Windows temp folder (a stray abs.m there). Never put libraries in the Utilities folder of a test copy: the main demo then calls the real installer.
Commit message ready: none
Context not carried over: MUTCD Part 3 was read in most, not all, of chapters 3A, 3B, 3C and 3E; Parts 8 and 9 and state rules were not. Test runs, all in Project_HandTrace\scratch, run side by side: claudeRun_testsA.m (functions), claudeRun_demoPanelsTest.m, claudeRun_testsB.m (demo pictures), claudeRun_testsC.m (main demo on a copy; after B, whose pictures it copies), claudeRun_markingsTest.m (seconds), claudeRun_releaseCheck.m.
