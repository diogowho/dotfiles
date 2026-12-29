let
  cfg = ''
    PasswordAuthentication no
    KbdInteractiveAuthentication no
    PubkeyAuthentication yes
    PermitRootLogin no
    PermitEmptyPasswords no
    MaxAuthTries 3

    KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512@openssh.com
    Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com
    MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com

    PubkeyAcceptedAlgorithms ssh-ed25519,ecdsa-sha2-nistp256
  '';
in
{
  environment.etc."ssh/sshd_config.d/050-sshd-hardening.conf".text = cfg;

  services.openssh = {
    enable = true;

    extraConfig = cfg;

    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
    ];
  };
}
