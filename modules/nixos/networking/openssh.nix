{
  services = {
    fail2ban.jails.sshd.settings.mode = "aggressive";

    openssh = {
      enable = true;
      startWhenNeeded = true;

      allowSFTP = true;

      enableRecommendedAlgorithms = false;

      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        AuthenticationMethods = "publickey";
        PubkeyAuthentication = "yes";
        ChallengeResponseAuthentication = "no";
        UsePAM = false;
        UseDns = false;
        X11Forwarding = false;
        HostbasedAuthentication = "no";
        IgnoreRhosts = "yes";
        PermitEmptyPasswords = "no";

        KexAlgorithms = [
          "mlkem768x25519-sha256"
          "sntrup761x25519-sha512@openssh.com"
        ];

        Macs = [
          "hmac-sha2-512-etm@openssh.com"
          "umac-128-etm@openssh.com"
        ];

        Ciphers = [
          "aes256-gcm@openssh.com"
          "aes128-gcm@openssh.com"
        ];

        PerSourceMaxStartups = 1;
        PerSourceNetBlockSize = "32:128";

        ClientAliveCountMax = 5;
        ClientAliveInterval = 60;
      };

      openFirewall = true;
      ports = [ 22 ];

      hostKeys = [
        {
          bits = 4096;
          path = "/etc/ssh/ssh_host_ed25519_key";
          type = "ed25519";
        }
      ];
    };
  };
}
