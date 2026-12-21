# Attribute paths that are not supported in Cyberus Linux.
#
# Null values use only the default message.
# String values are appended to the default message as an explanation.
#
# Why is this not in `pkgs/top-level/aliases.nix`?
# Because these attributes must stay present (and fail with a clear message) even with
# `allowAliases = false`. This lets us soft-remove packages without having to remove or
# update the whole chain of dependents. Unsupported dependents can be dealt with later,
# and an attribute can be revived here if a customer needs it.
let
  messages = {
    # Generic messages
    unstableVersion = "No support for unstable package versions.";
    unsupportedVariant = "No support for this package variant at this point in time.";
  };
in
# Keep sorted, use complete attribute paths.
{
  nixVersions.git = messages.unstableVersion;
  openssh_gssapi = messages.unsupportedVariant;
  openssh_hpn = messages.unsupportedVariant;
  openssh_hpnWithKerberos = messages.unsupportedVariant;
}
