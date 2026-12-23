{
  system.defaults = {
    WindowManager = {
      EnableTiledWindowMargins = true;
      EnableStandardClickToShowDesktop = false;
      EnableTilingByEdgeDrag = true;
      EnableTopTilingByEdgeDrag = true;
      GloballyEnabled = false; # Stage Manager
      HideDesktop = true;
      StageManagerHideWidgets = false;
      StandardHideDesktopIcons = true;
      StandardHideWidgets = false;
    };
    spaces.spans-displays = false;
    CustomUserPreferences.NSGlobalDomain = {
      NSQuitAlwaysKeepsWindow = false;
      AppleIconAppearanceTheme = "RegularAutomatic";
      AppleShowScrollBars = "WhenScrolling";
      NSScrollAnimationEnabled = true;
      AppleSpacesSwitchOnActivate = true;
    };
  };
}
