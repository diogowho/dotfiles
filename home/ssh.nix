{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    includes = [ "~/.orbstack/ssh/config" ];

    settings = {
      "*" = {
        addKeysToAgent = true;
        compression = true;
        forwardAgent = false;
        hashKnownHosts = true;
        userKnownHostsFile = "~/.ssh/known_hosts";
        serverAliveInterval = 0;
        serverAliveCountMax = 3;
        useKeychain = true;
        controlMaster = "no";
        controlPath = "~/.ssh/master-%r@%n:%p";
        controlPersist = "no";
      };

      # keep-sorted start block=yes newline_separated=yes
      "bgp.tools" = {
        hostname = "bgp.tools";
        user = "lg";
      };

      "github.com" = {
        hostname = "github.com";
        user = "git";
      };
      # keep-sorted end
    };
  };
  home.file = {
    ".ssh/id_ed25519.pub".text = ''
      ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBSSAFJG47+v2orJYHDuh+/Qs7Ov8Yq+/4ua62qCvItD meow
    '';
  };
}
