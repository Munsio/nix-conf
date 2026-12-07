flake := justfile_directory()
#set default-list := true

_default:
    @just --list

# Update flake inputs, build, and switch after confirmation
os-update:
    nh os switch -u -a {{flake}}

# Build and switch the local host
switch:
    nh os switch {{flake}}

# Build locally and deploy vortex over SSH (nixos-rebuild, not nh: see home-whirl.nix)
vortex-update:
    nixos-rebuild switch --flake {{flake}}#vortex --target-host martin@vortex.treml.group --sudo
