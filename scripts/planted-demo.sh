#!/bin/bash
# Planted-failure demo for the README first screen: runs on a scratch copy or a temp file,
# never edits the tree. Expected exit code: 1.
s=$(mktemp -d "${TMPDIR:-/tmp}/it.XXXXXX") && cp -R . "$s/w" && cd "$s/w" && python3 -c "p='kag/graph.py';t=open(p).read();o='return Answer(text, path=path, docs=docs,';assert t.count(o)==1;open(p,'w').write(t.replace(o,'return Answer(text, path=(), docs=docs,'))" && python3 -m pytest -q --tb=no -p no:cacheprovider
