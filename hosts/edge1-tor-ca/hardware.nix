{
  boot = {
    kernelModules = [ "virtio_net" ];
    initrd = {
      availableKernelModules = [
        "virtio_net"
        "virtio_pci"
        "virtio_scsi"
        "virtio_blk"
        "virtio_balloon"
        "sr_mod"
        "ext4"
      ];
      kernelModules = [
        "virtio_scsi"
        "virtio_pci"
      ];
    };
    loader.grub = {
      enable = true;
      efiSupport = true;
      efiInstallAsRemovable = true;
      configurationLimit = 2;
    };
  };

  swapDevices = [
    {
      device = "/swapfile";
      size = 5120;
    }
  ];

  disko = {
    devices.disk.main = {
      type = "disk";
      device = "/dev/sda";
      content = {
        type = "gpt";
        partitions = {
          boot = {
            type = "EF02";
            size = "1M";
            attributes = [ 0 ];
          };
          ESP = {
            type = "EF00";
            size = "100M";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [ "umask=0077" ];
            };
          };
          root = {
            size = "100%";
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/";
            };
          };
          swap = {
            size = "5G";
            content = {
              type = "swap";
            };
          };
        };
      };
    };
  };
}
