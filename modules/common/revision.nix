{ _class, self, ... }:
{
  system = {
    stateVersion = if (_class == "nixos") then "26.05" else 6;

    configurationRevision = self.shortRev or self.dirtyShortRev or "dirty";
  };
}
