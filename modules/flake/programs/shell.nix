{
  mkShellNoCC,
  just,
  gitMinimal,
  treefmt-wrapped,
}:
mkShellNoCC {
  name = "flake";

  packages = [
    just
    gitMinimal
    treefmt-wrapped
  ]
  ++ treefmt-wrapped.runtimeInputs;

  env.DIRENV_LOG_FORMAT = "";
}
