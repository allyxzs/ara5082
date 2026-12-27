CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5082-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5082 demo
grafico:
	./bin/ara5082 grafico assets/grafico.svg
serve:
	./bin/ara5082 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5082 demo
	./bin/ara5082 grafico /tmp/ara5082-grafico.svg
	diff assets/grafico.svg /tmp/ara5082-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5082-bin
clean:
	rm -f bin/ara5082-bin
