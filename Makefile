CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5659-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5659 demo
grafico:
	./bin/ara5659 grafico assets/grafico.svg
serve:
	./bin/ara5659 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5659 demo
	./bin/ara5659 grafico /tmp/ara5659-grafico.svg
	diff assets/grafico.svg /tmp/ara5659-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5659-bin
clean:
	rm -f bin/ara5659-bin
