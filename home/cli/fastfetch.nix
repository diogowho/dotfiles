{
  programs.fastfetch = {
    enable = true;

    settings = {
      display = {
        separator = " ";
      };
      logo = {
        padding.top = 1;
        type = "small";
      };
      modules = [
        {
          key = "╭───────────╮";
          type = "custom";
        }
        {
          key = "│ {#35} kernel  {#keys}│";
          type = "kernel";
        }
        {
          key = "│ {#34}{icon} distro  {#keys}│";
          type = "os";
        }
        {
          key = "│ {#32} shell   {#keys}│";
          type = "shell";
        }
        {
          key = "│ {#31} term    {#keys}│";
          type = "terminal";
        }
        {
          key = "│ {#33}󰍛 cpu     {#keys}│";
          type = "cpu";
        }
        {
          key = "│ {#35} memory  {#keys}│";
          type = "memory";
        }
        {
          key = "│ {#33}󰅐 uptime  {#keys}│";
          type = "uptime";
        }
        {
          key = "╰───────────╯";
          type = "custom";
        }
      ];
    };
  };
}
