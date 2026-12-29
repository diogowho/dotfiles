flake := env('FLAKE', justfile_directory())

[private]
default:
    @just --list --unsorted

[macos]
[no-exit-message]
setup host *args="--extra-experimental-features nix-command --extra-experimental-features flakes":
    sudo nix run github:LnL7/nix-darwin {{ args }} -- switch --flake .#{{ host }}

[macos]
[no-exit-message]
switch *args:
    sudo darwin-rebuild switch --flake {{ flake }} {{ args }}

[no-exit-message]
update:
    nix flake update \
      --refresh \
      --commit-lock-file \
      --commit-lockfile-summary "flake.lock: update all inputs" \
      --flake {{ flake }}

[no-exit-message]
deploy host *args="--elevate run0 --no-reexec":
    {{ if os() == "macos" { "nix run nixpkgs#nixos-rebuild --" } else { "nixos-rebuild" } }} switch --flake .#{{ host }} --target-host {{ host }} --build-host {{ host }} {{ args }}

[no-exit-message]
deploy-all:
    just deploy core1-lon-gb
    just deploy edge1-fra-de
    just deploy edge1-tor-ca

[no-exit-message]
install host:
    nix run github:nix-community/nixos-anywhere -- --flake {{ flake }} --target-host {{ host }}

[group('utils')]
[no-exit-message]
verify *args:
    nix-store --verify {{ args }}

alias fix := repair

[group('utils')]
[no-exit-message]
repair: (verify "--check-contents --repair")

[group('utils')]
[no-exit-message]
clean:
    nix-collect-garbage --delete-older-than 3d
    nix store optimise

[group('utils')]
[no-exit-message]
fmt:
    just --fmt
    nix fmt
