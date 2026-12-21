{ config, lib, ... }:
let
  mkDistroOverride = lib.mkOverride 1400;
in
{
  config = {
    system.nixos =
      lib.attrsets.mapAttrs (_: mkDistroOverride) {
        vendorName = "Cyberus Technology GmbH";

        distroName = "Cyberus Linux";
        distroId = "cyberus-linux";
      }
      // {
        extraOSReleaseArgs = lib.attrsets.mapAttrs (_: mkDistroOverride) {
          HOME_URL = "https://cyberus-linux.com/";
          VENDOR_URL = "https://cyberus-technology.de/";
          DOCUMENTATION_URL = "https://docs.cyberus-linux.com/";
          SUPPORT_URL = "https://docs.cyberus-linux.com/support/";
          SUPPORT_END = "2031-05-31";
        };
      };

    system.defaultChannel = mkDistroOverride "https://channels.cyberus-linux.com/channel/cyberus-linux-${config.system.nixos.release}.tar.xz";

    nix.settings = {
      trusted-public-keys = [
        "ctrl-os:baPzGxj33zp/P+GAIJXsr8ss9Law+qEEFViX1+flbv8="
      ];

      substituters = [
        "https://cache.cyberus-linux.com/"
      ];
    };
  };
}
