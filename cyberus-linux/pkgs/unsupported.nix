# Attribute paths that are not supported in Cyberus Linux.
#
# Keys are complete attribute paths, written as dot-separated strings.
# Null values use only the default message.
# String values are appended to the default message as an explanation.
#
# Why is this not in `pkgs/top-level/aliases.nix`?
# Because inside Nixpkgs these attributes must stay present (and fail with a clear
# message) even with `allowAliases = false`. This lets us soft-remove packages without
# having to remove or update the whole chain of dependents. Unsupported dependents can
# be dealt with later, and an attribute can be revived here if a customer needs it.
# See `./overlay.nix` for how they are handled.
let
  messages = {
    # Generic messages
    unstableVersion = "No support for unstable package versions.";
    unsupportedVariant = "No support for this package variant at this point in time.";

    # Ecosystem or package-specific messages
    kernelFork = "No support for kernel forks. Use a mainline LTS kernel instead.";
    vendorKernel = "No support for vendor kernels. Use a mainline LTS kernel instead.";
  };
in
# Keep sorted.
#
# Aliases (e.g. `linux_rpi3`, `linuxPackages_rpi4`) are not listed. They point at the
# `linuxKernel` attributes below and fail with their message.
{
  "linuxKernel.kernels.linux_rpi1" = messages.vendorKernel;
  "linuxKernel.kernels.linux_rpi2" = messages.vendorKernel;
  "linuxKernel.kernels.linux_rpi3" = messages.vendorKernel;
  "linuxKernel.kernels.linux_rpi4" = messages.vendorKernel;
  "linuxKernel.kernels.linux_xanmod" = messages.kernelFork;
  "linuxKernel.kernels.linux_xanmod_latest" = messages.kernelFork;
  "linuxKernel.kernels.linux_xanmod_stable" = messages.kernelFork;
  "linuxKernel.kernels.linux_zen" = messages.kernelFork;
  "linuxKernel.packages.linux_rpi1" = messages.vendorKernel;
  "linuxKernel.packages.linux_rpi2" = messages.vendorKernel;
  "linuxKernel.packages.linux_rpi3" = messages.vendorKernel;
  "linuxKernel.packages.linux_rpi4" = messages.vendorKernel;
  "linuxKernel.packages.linux_xanmod" = messages.kernelFork;
  "linuxKernel.packages.linux_xanmod_latest" = messages.kernelFork;
  "linuxKernel.packages.linux_xanmod_stable" = messages.kernelFork;
  "linuxKernel.packages.linux_zen" = messages.kernelFork;
  "linuxPackages_xanmod" = messages.kernelFork;
  "linuxPackages_xanmod_latest" = messages.kernelFork;
  "linuxPackages_xanmod_stable" = messages.kernelFork;
  "linuxPackages_zen" = messages.kernelFork;
  "linux_xanmod" = messages.kernelFork;
  "linux_xanmod_latest" = messages.kernelFork;
  "linux_xanmod_stable" = messages.kernelFork;
  "linux_zen" = messages.kernelFork;
  "nixVersions.git" = messages.unstableVersion;
  "openssh_gssapi" = messages.unsupportedVariant;
  "openssh_hpn" = messages.unsupportedVariant;
  "openssh_hpnWithKerberos" = messages.unsupportedVariant;
}
