PY ?= python3

.PHONY: test mutants regen

test:
	$(PY) -m pytest -q

# 4 planted defects must each turn the tests red; the comment-only control must stay green
mutants:
	$(PY) scripts/selftest.py && echo "mutants 4/4 caught"

# rebuild corpus, questions, results and the README results block from fixed seeds
regen:
	PYTHONDONTWRITEBYTECODE=1 $(PY) gen_corpus.py
	PYTHONDONTWRITEBYTECODE=1 $(PY) bench.py run > /dev/null
	PYTHONDONTWRITEBYTECODE=1 $(PY) bench.py readme --readme README.md --results results/RESULTS.md

.PHONY: selftest
selftest: mutants  ## planted-bug run: every planted bug must be caught
