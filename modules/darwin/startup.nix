{ inputs, ... }:
{
  imports = [
    inputs.darwin-login-items.darwinModules.default
  ];

  environment.loginItems = {
    enable = true;
    items = [
      "/Applications/1Password.app"
      "/Applications/Rex.app"
      "/Applications/OrbStack.app"
      "/Applications/UniFi Endpoint.app"
    ];
  };
}
