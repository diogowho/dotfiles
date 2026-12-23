{
  treefmt,

  # keep-sorted start
  deadnix,
  keep-sorted,
  nixfmt,
  stylua,
  # keep-sorted end
}:
treefmt.withConfig {
  runtimeInputs = [
    # keep-sorted start
    deadnix
    keep-sorted
    nixfmt
    stylua
    # keep-sorted end
  ];

  settings = {
    on-unmatched = "info";
    tree-root-file = "flake.nix";

    formatter = {
      # keep-sorted start block=yes newline_separated=yes
      deadnix = {
        command = "deadnix";
        options = [ "--edit" ];
        includes = [ "*.nix" ];
      };

      keep-sorted = {
        command = "keep-sorted";
        includes = [ "*" ];
      };

      nixfmt = {
        command = "nixfmt";
        includes = [ "*.nix" ];
      };

      stylua = {
        command = "stylua";
        includes = [ "*.lua" ];
      };
      # keep-sorted end
    };
  };
}
