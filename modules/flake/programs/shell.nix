{
  mkShellNoCC,
  just,
  gitMinimal,
  sops,
  treefmt-wrapped,
}:
mkShellNoCC {
  name = "flake";

  packages = [
    just
    gitMinimal
    sops
    treefmt-wrapped
  ]
  ++ treefmt-wrapped.runtimeInputs;

  env.DIRENV_LOG_FORMAT = "";
}
