{ config, ... }:
{
  system.defaults.screencapture = {
    disable-shadow = false;
    include-date = true;
    location = "/Users/${config.system.primaryUser}/Pictures";
    save-selections = true;
    show-thumbnail = true;
    target = "clipboard";
    type = "png";
  };
}
