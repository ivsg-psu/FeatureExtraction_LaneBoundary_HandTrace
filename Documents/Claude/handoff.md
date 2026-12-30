# Handoff — 2026-12-30 15:25 ET
Was doing: W014, the move to template v1.11 and the repairs its check asked for; built and tested hidden.
Files touched (uncommitted): none after the last commit (see git log). Branch: claude/2026-12-27-kit-add.
Running now: nothing
Next step: on Sean's yes to Q009: (1) run script_demo_HandTrace once hidden, so the installer fetches the newest libraries, then the three test runs again; (2) update CLAUDE.md as W012 lists. After T001: cut the notes from the main demo's history into README.md, "Release notes", run the template check, then skill merge-and-release.
Open questions: Q009 (the Kit asks about the installer; the CLAUDE.md half needs Sean's yes in this chat)
Waiting on the user: Q009, T001
Gotchas found this session: CLAUDE.md is out of date in the places listed under W012: trust the work queue over it. Hidden runs: no map pictures (stand-ins), and filled areas on a map are never drawn. Do not start MATLAB in the Windows temp folder (a stray abs.m there). A saved session links to inner functions of the menu tool by name; renaming one makes MATLAB warn at loading, which Load Data keeps quiet (test case 20006).
Commit message ready: none
Context not carried over: the installer, the satellite pictures and real clicks were not run. Test runs, all in Project_HandTrace\scratch, independent of each other: claudeRun_testsA.m (five test scripts), claudeRun_testsB.m (demoPanels, every demo, pictures), claudeRun_testsC.m (main demo and real sessions on copies; copies new pictures to Images).
