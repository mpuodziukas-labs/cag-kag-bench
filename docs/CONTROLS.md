# Controls

This is a control template, not an operating control. Each row names a NIST control this repo supports and the command that shows it. "Supports" means the repo is evidence toward the control. It does not mean that any system has put the control in place or that the control works there.

<!-- controls:begin sha=755d19d5 -->
| framework | control | control title | what this repo does | proving command |
|---|---|---|---|---|
| NIST AI 600-1 | GAI: Confabulation | Confabulation | Tests that the KAG walker returns a provenance path and refuses unsupported edges. | `python3 -m pytest -q tests/test_kag.py` |
| NIST AI RMF 1.0 | MEASURE 2.3 | AI systems evaluated for trustworthy characteristics | Checks the benchmark and README results block against the committed results. | `python3 -m pytest -q tests/test_bench.py` |
| NIST SP 800-53 Rev 5 | SI-7 | Software, Firmware, and Information Integrity | Checks that the corpus and question set rebuild byte for byte from the seed. | `python3 -m pytest -q tests/test_corpus.py` |
| NIST SP 800-53 Rev 5 | SA-11 | Developer Testing and Evaluation | Plants four defects and requires red tests, with a comment-only control staying green. | `make mutants` |
<!-- controls:end -->

The OSCAL file [controls/assessment-results.json](controls/assessment-results.json) also holds the 3 SP 800-53 and AI RMF rows. The receipts-to-oscal tool wrote it in OSCAL 1.1.x from one run of each command. It leaves out the CSF 2.0, SSDF and AI 600-1 rows, because the tool reads only SP 800-53 and AI RMF ids. A script writes this page. To change it, edit the row source and rebuild.
