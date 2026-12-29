{
  inputs,
  self,
  config,
  ...
}:
{
  imports = [ inputs.sops.homeManagerModules.sops ];

  sops = {
    defaultSopsFile = "${self}/secrets/${config.system.primaryUser}.yaml";
    age.keyFile = "${config.home.homeDirectory}/age.txt";
  };
}
