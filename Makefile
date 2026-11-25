STRICTA ?= ../stricta/stricta
STRLIB  ?= ../strlib

.PHONY: test clean

test:
	@set -e; \
	for f in tests/test_*.str; do \
		name=$$(basename "$$f" .str); \
		$(STRICTA) -I . -I $(STRLIB) "$$f" -o "/tmp/vulture_$$name"; \
		"/tmp/vulture_$$name"; \
		rm -f "/tmp/vulture_$$name"; \
	done; \
	echo "ALL VULTURE TESTS PASSED"

clean:
	rm -f *.ll *.o
