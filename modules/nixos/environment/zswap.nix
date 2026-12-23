{ config, ... }:
{
  boot.zswap = {
    enable = config.swapDevices != [ ];

    maxPoolPercent = 15;
  };
}
