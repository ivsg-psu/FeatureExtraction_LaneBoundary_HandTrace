# Handoff — 2026-12-30 15:42 ET
Was doing: W013, the check before the installer run; stopped, since one library file in Utilities/ was changed by hand (Q010). HandTrace no longer needs that change (B008).
Files touched (uncommitted): none after the last commit (see git log). Branch: claude/2026-12-27-kit-add.
Running now: nothing
Next step: on Sean's yes to Q010: (1) run script_demo_HandTrace once hidden, so the installer fetches the newest libraries, then the three test runs again; if it fails, do not run it again. (2) On Sean's yes to Q009 in this chat: update CLAUDE.md as W012 lists. After T001: cut the notes from the main demo's history into README.md, "Release notes", run the template check, then skill merge-and-release.
Open questions: Q010 (the Kit asks it); Q009 (CLAUDE.md, needs Sean's yes in this chat)
Waiting on the user: Q009, Q010, T001
Gotchas found this session: CLAUDE.md is out of date in the places listed under W012: trust the work queue over it. Hidden runs: no map pictures (stand-ins), and filled areas on a map are never drawn. Do not start MATLAB in the Windows temp folder (a stray abs.m there). A saved session links to inner functions of the menu tool by name; renaming one makes MATLAB warn at loading, which Load Data keeps quiet (test case 20006).
Commit message ready: none
Context not carried over: the installer, the satellite pictures and real clicks were not run. Test runs, all in Project_HandTrace\scratch, independent of each other: claudeRun_testsA.m (five test scripts), claudeRun_testsB.m (demoPanels, every demo, pictures), claudeRun_testsC.m (main demo and real sessions on copies; copies new pictures to Images).
