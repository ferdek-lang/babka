# BABKA - testy dla Ferdka. Wymaga ferdek w PATH (albo FERDEK=/ścieżka/do/ferdek).
FERDEK ?= ferdek

test:
	@$(FERDEK) test tests > /dev/null || { $(FERDEK) test tests; exit 1; }
	@$(FERDEK) tests/oblane.ferdek > $${TMPDIR:-/tmp}/babka_oblane.out 2>&1; rc=$$?; \
	  [ $$rc -eq 1 ] || { echo "--- oblane.ferdek: kod $$rc zamiast 1"; exit 1; }; \
	  diff -u tests/oblane.out $${TMPDIR:-/tmp}/babka_oblane.out || exit 1
	@out=$$(BABKA_TYLKO="do góry" $(FERDEK) tests/dziala_test.ferdek); \
	  echo "$$out" | grep -q "✓ kanapa do góry" && ! echo "$$out" | grep -q "bez haka" \
	  || { echo "--- BABKA_TYLKO nie filtruje:"; echo "$$out"; exit 1; }
	@echo "--- babka: OK"

.PHONY: test
