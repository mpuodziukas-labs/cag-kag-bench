# Spec

What the repo shows and the command that checks it.

| Claim | Command |
|---|---|
| A stdlib BM25 retriever ranks and truncates as designed | `python3 -m pytest -q tests/test_bm25.py` |
| The CAG cache packs under a token budget and never serves a stale entry after a doc edit | `python3 -m pytest -q tests/test_cag.py` |
| The KAG walker answers multi-hop questions with a provenance path and refuses unsupported edges | `python3 -m pytest -q tests/test_kag.py` |
| The corpus and question set rebuild byte-identically from the seed | `python3 -m pytest -q tests/test_corpus.py` |
| The benchmark and README results block match the committed results | `python3 -m pytest -q tests/test_bench.py` |
| Four planted defects turn the tests red and a comment-only control stays green | `make mutants` |
| Data, results and the README block rebuild with no diff | `make regen` |
| Full local check | `make test` |
