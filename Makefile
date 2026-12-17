# Also works before nix-darwin enables flakes on the first switch.
NIX := nix --extra-experimental-features "nix-command flakes"

.PHONY: help install-nix check darwin-rebuild fmt flake-update nix-gc

help:
	@echo "  install-nix          Install Nix"
	@echo "  check                Build the configuration without activating it"
	@echo "  darwin-rebuild       Build and activate the configuration with the pinned nix-darwin"
	@echo "  fmt                  Format Nix files"
	@echo "  flake-update         Update flake inputs"
	@echo "  nix-gc               Delete old generations and collect garbage"

install-nix:
	bash -o pipefail -c 'curl -fsSL https://nixos.org/nix/install | sh -s -- --daemon --yes --no-channel-add'

check:
	$(NIX) flake check --no-update-lock-file

darwin-rebuild:
	$(NIX) run .#darwin-rebuild -- switch --sudo --flake .

fmt:
	$(NIX) fmt

flake-update:
	$(NIX) flake update

nix-gc:
	nix-collect-garbage -d
	sudo nix-collect-garbage -d
