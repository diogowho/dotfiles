{
  inputs,
  self,
  config,
  ...
}:
let
  name = config.system.primaryUser;
in
{
  imports = [ inputs.sops.darwinModules.sops ];

  sops = {
    defaultSopsFile = "${self}/secrets/${name}.yaml";
    age.keyFile = "/Users/${name}/age.txt";
    gnupg.sshKeyPaths = [ ];
  };
}
