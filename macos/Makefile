SHELL := /bin/bash
.DEFAULT_GOAL := help

.PHONY: help check doctor fetch wine llvm dxmt prefix install-dxmt smoke

help: ## Show available targets
	@awk 'BEGIN {FS = ":.*## "; printf "dwproton-mac targets:\n\n"} /^[a-zA-Z0-9_-]+:.*## / {printf "  %-14s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

check: ## Validate repository scripts and required project files
	@bash scripts/check.sh

doctor: ## Inspect this Mac without installing anything
	@bash scripts/doctor.sh

fetch: ## Fetch the pinned DWProton, Wine, and DXMT source trees
	@bash scripts/fetch-sources.sh

wine: ## Build the experimental x86_64 macOS Wine runtime
	@bash scripts/build-wine.sh

llvm: ## Build the x86_64 LLVM 15 toolchain required by DXMT
	@bash scripts/build-llvm15.sh

dxmt: ## Build DXMT against Wine and LLVM 15
	@bash scripts/build-dxmt.sh

prefix: ## Create or update the isolated Wine prefix
	@bash scripts/prepare-prefix.sh

install-dxmt: ## Stage the built DXMT runtime for the project launcher
	@bash scripts/install-dxmt.sh

smoke: ## Run a minimal Wine command in the isolated prefix
	@bash scripts/smoke-test.sh
