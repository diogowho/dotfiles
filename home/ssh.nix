{ config, ... }:
{
  programs.ssh = {
    enable = true;
    package = null;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        addKeysToAgent = true;
        compression = true;
        forwardAgent = false;
        hashKnownHosts = true;
        userKnownHostsFile = "~/.ssh/known_hosts";
        serverAliveInterval = 0;
        serverAliveCountMax = 3;
        controlMaster = "no";
        controlPath = "~/.ssh/master-%r@%n:%p";
        controlPersist = "no";
      };

      # keep-sorted start block=yes newline_separated=yes
      "bgp.tools" = {
        hostname = "bgp.tools";
        user = "lg";
      };

      "core1-lon-gb".hostname = "45.15.106.12";

      "edge1-fra-de".hostname = "193.148.249.238";

      "edge1-tor-ca".hostname = "207.174.104.90";

      "github.com" = {
        hostname = "github.com";
        user = "git";
        identityFile = "${config.home.homeDirectory}/.ssh/id_gh";
      };

      "tangled.org" = {
        hostname = "tangled.org";
        user = "git";
        identityFile = "${config.home.homeDirectory}/.ssh/id_tngl";
      };
      # keep-sorted end
    };
  };

  home.file.".ssh/id_mldsa44_ed25519.pub".text =
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAB6NLs3puAH72DCFMdM6viirj96hKMR/8ezUTDUs8Or+/If+fiIuxoKtHuhBbPttyOs7qTXMaD3Ep4beUzTBV5q3yJ1Q0mQ3ovKccKgJv60jMHwvAF1srtv4c9mKZZ5Yfm5LE1WxqGgizmAJUQuAS7ZU12j/CjAbXdnW8xDz16OoctbFKjQ5rSq8Wvwl54JkaKMjWox5ZWa857mrNPxdCAhDJ7V7Zeimw9Rio6prwMv21teDWzh1/qvx88X0SzA0pFJ9nWSPnUspE1AKrvZp3D+tbAm5Qb3vwUXtvsEApH1YqgH/CCsuktqAtT1Expv1xsActE/cStSIfp+GeT+I9n2nzJxVma2Mnr9aX3k6hj6hJRMBuhYf/sFPYoUaOLu8RBqjs+wHQ/vCnemF/R+cehgoUubLAsEbBS5jizA36dodChmLXZcHj50sZ24iHnlDz+TQgsaU0DFZ6H/Tvs5S2dEZB8N0rxvCqKWmnUjawg3buU549i1q7cJo1yocFJN8SlAoeP5ggO0UkEFjYjYQ2kjfhTEQbCV8VOp2PqB5Y5ga1+NANnPQrUfCrIhS5ZWFnmCX/TjiCnOcc2819XPKPv3iUIhCjU4xVpUtEdjfuDke0xPmditUgVOPt/qURKnCCz7m3cH3NImWPojimW+9oRBeyFyz+oAAVAM1c5mMGMJRJrpufm0a8V71f5EGKrTvtxmWNH4z2YAX4K/qRXcfOxk9UO9IIrMmCq+7l/ww2gvY5ga+LNaZ8RhXaDeQWuLClM/hjR20Q8NKmvmHZxMs1CvBNCpdN6DscAXPs1NM5TKQrvVwP5HL1aQ8QBn7fkbvqSh4PdbGJZ6zhR3obXupiiuPoyehjHLM/DZD5pWvIaG7jLE4B0O+ovS9WC8Sny7qT29gPmuijIa6u+8hfE9da7kQYcyOS5NujOSEYLuWcLow85uLLRB8wgdJMIOsNDkW6WA4sQN6AjN6h9FUJptDsacIHJ1IHMUWLBB/+4nqcNl6Vy8dqr41VTsK5Hpyd2txenzkt+piLyXG64xBbxa0rhsP5Cy0FntoWHQHlSXIWpbUc1TtFl9TL7b2+sIspIbDLlfvbQ1bJmRU0bu/4i7OesdpnlGf9EZPZ0URpoH0z2Z47PQ3oB/vGhyHWFM3/9sqFUi9zfGmwu1M2kYyhSd/T/R03bUYFcM6mTCLuS/Q/v1GrB26ruy025Mbv6jKmIXOKsnV8O+SqoCKPjh401wmVtL/85XRa15uOwyTRbHbJe0lqfWSBTLSn9EvqtTUylH8CuDFqWgJJ3vwKTFgtCMKwfcx23Hn4AHyskhBQTf6xSlYl+mMF3ynli47i1tP6NkOwqnSTeODS2Mbjd3A0gcqAMhMc2oIrwJYeBhhCLaVXgOgQ6p+b90kpz4AqI+Iv3OQsXPcIUmOyvVvtZ2k+rWm48LDoixRGXRD2WA12sZUWXSzZfUOSapV4GWw+necj2VNh2KQWj3rf+l+ztT8KUMr+GZ1NJPJ+8Go8PplicTQp1R47CUzAhEtMXgHnraxaKnklEd1YyiZlpEAcW9DpqMCiqapJIKn6nDUyjKgPv76fw5EILCJyudKyxpV4gQ4aUEh8kc7rfYQwE0nW2xvuYsLmENYQVv9Ksw0unsU20D9jqzHboQE6XR1IXdUxAx7m0BOeRq+4z76W3/38yKvNDMDIXJjfaBlKKLsXBtyAwXXCacIUyXyWgDCxxigBjQB+Lh+Dh77eB3KXsblcC0amstyimfm8QOXIFtlwpx4QvJuuGAMXLyFJmNKlRDY9iJQQG+B0";
}
