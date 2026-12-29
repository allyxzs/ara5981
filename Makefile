CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5981-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5981 demo
grafico:
	./bin/ara5981 grafico assets/grafico.svg
serve:
	./bin/ara5981 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5981 demo
	./bin/ara5981 grafico /tmp/ara5981-grafico.svg
	diff assets/grafico.svg /tmp/ara5981-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5981-bin
clean:
	rm -f bin/ara5981-bin
