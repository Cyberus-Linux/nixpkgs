#
# NOTE: This overlay is included in `pkgs/top-level/stage.nix`.
#
# This overlay applies fixups in ways Nixpkgs cannot handle natively.
#
# Keep usage to a minimum. When feasible, prefer updating the actual packages with
# Nixpkgs backports.
#
# For now, this mainly makes `cyberus-linux/pkgs/unsupported.nix` work.
#
final: prev:
let
  inherit (prev) lib;

  unsupported = import ./unsupported.nix;

  # Turn the nested attribute set of messages into a flat list of { path; message; }.
  collectPaths =
    prefix: attrs:
    lib.concatLists (
      lib.mapAttrsToList (
        name: value:
        let
          path = prefix ++ [ name ];
        in
        if lib.isAttrs value then
          collectPaths path value
        else
          [
            {
              inherit path;
              message = value;
            }
          ]
      ) attrs
    );

  mkThrow =
    { path, message }:
    builtins.throw (
      "Package or dependency unsupported in Cyberus Linux.\n"
      + "       The attribute ${lib.showAttrPath path} is not supported in Cyberus Linux."
      + lib.optionalString (lib.isString message) "\n       Details: ${message}"
    );

  # Replace every unsupported attribute path with a throw, keeping everything else
  # in the enclosing attribute sets (e.g. the other `nixVersions`) intact.
  updated = lib.updateManyAttrsByPath (map (entry: {
    inherit (entry) path;
    update = _: mkThrow entry;
  }) (collectPaths [ ] unsupported)) prev;
in
# Only return the top-level attributes we touched.
lib.getAttrs (lib.attrNames unsupported) updated
// {
  # Canary value for quick checks.
  cyberus-linux = {
    version = lib.trivial.release;
  };
}
