# Handoff — 2026-12-30 16:54 ET
Was doing: the release request for HandTrace_2026_12_30, sent to the Kit; the code, README notes and tests are ready.
Files touched (uncommitted): none after the last commit (see git log). Branch: claude/2026-12-27-kit-add.
Running now: nothing
Next step: on Sean's yes to Q011: a clean install of a copy in an empty temp folder (W016). On Sean's yes to Q009 in this chat: update CLAUDE.md as W012 lists. After T001: fix what Sean finds, change the release name if the date has moved (README.md and the main demo's history), run the template check again, then the merge request (skill merge-and-release).
Open questions: Q009 (CLAUDE.md, needs Sean's yes in this chat); Q011 (the Kit asks it)
Waiting on the user: Q009, Q011, T001
Gotchas found this session: CLAUDE.md is out of date in the places listed under W012: trust the work queue over it. Hidden runs: no map pictures (stand-ins), and filled areas on a map are never drawn. Do not start MATLAB in the Windows temp folder (a stray abs.m there). Never put libraries in the Utilities folder of a test copy: the main demo then calls the real installer. The newest DebugTools takes libraries of another folder named HandTrace off the path.
Commit message ready: none
Context not carried over: satellite pictures and real clicks were never tried. Test runs, all in Project_HandTrace\scratch, independent of each other: claudeRun_testsA.m, claudeRun_testsB.m, claudeRun_testsC.m, claudeRun_releaseCheck.m (DebugTools' release check on a copy), claudeRun_oldTool.m (B008).
