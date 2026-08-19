HOST ?= hugin
PROFILE ?= unstable

USER ?= $(shell whoami)

FLAKE_PATH ?= .

GCROOTS_DIR ?= /nix/var/nix/gcroots/per-user/root

.PHONY: help check-root gens status gens-clean clean-result \
	check-syntax build test switch switch-stable protect-gen unprotect-gen update \
	home-build home-switch \
	s b t ss pg ug gc cr cs u hb hs

# ========== Helpers ==========
help:  ## Show this help
	@echo "Available targets:"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

check-root:  ## Check sudo rights early
	@echo " Checking sudo permissions..."
	@sudo -v
	@echo " Sudo access confirmed"

gens:  ## List all system generations
	@echo " Listing all generations:"
	sudo nixos-rebuild list-generations

status:  ## Show system status information
	@echo "󱄅 System status:"
	@echo "Host: $(HOST)"
	@echo "NixOS version: $(shell nixos-version)"
	@echo "Current generation: $(shell nixos-rebuild list-generations | grep current | awk '{print $$1}')"

gens-clean: check-root  ## Remove all old generations except current and protected
	@echo "󱕖 Cleaning old generations..."
	sudo nix-collect-garbage --delete-old
	@echo " Cleanup completed"
gc: gens-clean  ## Alias for gens-clean

clean-result:  ## Remove result directory
	@if [ -L result ]; then \
		echo "󱕖 Cleaning result symlink..."; \
		rm -f result; \
	fi
	@echo " OK."
cr: clean-result  ## Alias for clean-result

# ========== System goals ==========
check-syntax:  ## Validate flake syntax and configuration
	@echo " Checking flake syntax..."
	@nix flake check --no-build
	@echo " Flake syntax is valid"
cs: check-syntax ## Alias for check-syntax

build: check-root check-syntax  ## Build the system configuration (PROFILE=unstable|stable|fallback)
	@echo "󱌢  Building system configuration for $(HOST)-$(PROFILE)..."
	sudo nixos-rebuild build --flake .#$(HOST)-$(PROFILE)
	@echo " Build completed successfully"
b: build  ## Alias for build

test: check-root check-syntax  ## Test configuration without permanent switch (PROFILE=unstable|stable|fallback)
	@echo " Testing configuration for $(HOST)-$(PROFILE)..."
	sudo nixos-rebuild test --flake .#$(HOST)-$(PROFILE)
	@echo " Test completed successfully"
t: test  ## Alias for test

switch: check-root check-syntax  ## Switch to new configuration (PROFILE=unstable|stable|fallback, default: unstable)
	@echo " Switching to new configuration for $(HOST)-$(PROFILE)..."
	sudo nixos-rebuild switch --flake .#$(HOST)-$(PROFILE) --option keep-going true
	@echo " Switch completed successfully"
s: switch  ## Alias for switch

switch-stable: check-root check-syntax  ## Switch to stable profile and protect the resulting generation from cleanup
	@echo " Switching to stable configuration for $(HOST)..."
	sudo nixos-rebuild switch --flake .#$(HOST)-stable --option keep-going true
	@echo " Verifying the new generation is actually active..."
	@label=$$(readlink /run/current-system | grep -o 'hugin-stable' || true); \
	if [ -z "$$label" ]; then \
		echo " WARNING: active system label does not look like a stable build, skipping protection"; \
		exit 1; \
	fi
	@$(MAKE) protect-gen
	@echo " Stable switch completed and generation protected"
ss: switch-stable  ## Alias for switch-stable

protect-gen: check-root  ## Protect current system generation from nix-collect-garbage via a GC root
	@mkdir -p $(GCROOTS_DIR)
	$(eval CURRENT_GEN := $(shell nixos-rebuild list-generations | awk '/current/{print $$1}'))
	@echo " Protecting generation $(CURRENT_GEN)..."
	sudo ln -sfn /nix/var/nix/profiles/system-$(CURRENT_GEN)-link $(GCROOTS_DIR)/stable-gen-$(CURRENT_GEN)
	@echo " Generation $(CURRENT_GEN) is now protected (gcroot: $(GCROOTS_DIR)/stable-gen-$(CURRENT_GEN))"
pg: protect-gen  ## Alias for protect-gen

unprotect-gen: check-root  ## Remove protection from a generation (GEN=<number> required)
	@if [ -z "$(GEN)" ]; then \
		echo " GEN is required, e.g. make unprotect-gen GEN=42"; \
		exit 1; \
	fi
	sudo rm -f $(GCROOTS_DIR)/stable-gen-$(GEN)
	@echo " Generation $(GEN) is no longer protected"
ug: unprotect-gen  ## Alias for unprotect-gen

update:  ## Update all flake inputs
	@echo "󰏔 Updating all flake inputs..."
	nix flake update
	@echo " Flake inputs updated"
u: update  ## Alias for update

# ========== Home manager goals ==========
home-build: check-syntax  ## Build home-manager configuration
	@echo "󰟕 Building home-manager configuration for $(USER)@$(HOST)..."
	@home-manager build --flake .#$(USER)@$(HOST) --show-trace
	@echo " Home configuration build completed"
hb: home-build  ## Alias for home-build

home-switch: check-syntax  ## Build and switch to new home-manager configuration
	@echo "󰜏 Switching to new home-manager configuration..."
	@home-manager switch --flake .#$(USER)@$(HOST) --show-trace -b backup
	@echo " Home configuration switch completed"
hs: home-switch  ## Alias for home-switch
