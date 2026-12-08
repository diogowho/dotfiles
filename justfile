[no-exit-message]
[macos]
setup host *args:
  sudo nix run github:LnL7/nix-darwin {{args}} -- switch --flake .#{{host}}

[no-exit-message]
[macos]
switch *args:
  sudo darwin-rebuild switch {{args}}
