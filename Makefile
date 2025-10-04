help: ## Print documentation
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

.PHONY: build
build: ## Build the project
	rm -rf output
	purs compile --source-globs-file sources.txt +RTS -sstats.txt -RTS

.PHONY: hp
hp: ## Generate heap profile
	hp2ps -c -M -m100 purs.hp
	ps2pdf purs.ps output.pdf
	open output.pdf
