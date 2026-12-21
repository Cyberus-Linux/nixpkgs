#
# NOTE: This overlay is included in `pkgs/top-level/stage.nix`.
#
# This overlay applies fixups in ways Nixpkgs cannot handle natively.
#
# Keep usage to a minimum. When feasible, prefer updating the actual packages with
# Nixpkgs backports.
#
# For now, this mainly makes `cyberus-linux/pkgs/unsupported.nix` work:
#
# - Inside Nixpkgs, unsupported attributes throw. Dependents keep evaluating and
#   only fail when they actually use one.
# - With `allowAliases = false`, `pkgs/top-level/default.nix` calls
#   `cyberus-linux.removeUnsupported` to drop them from the public package set, as
#   upstream does for removed packages. Tools that walk the package set without
#   catching errors (e.g. `packages-info.nix` in the tarball job) need this.
#
final: prev:
let
  inherit (prev) lib;

  # List of { path; message; }.
  unsupported = lib.mapAttrsToList (name: message: {
    path = lib.splitString "." name;
    inherit message;
  }) (import ./unsupported.nix);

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
  }) unsupported) prev;
in
# Only return the top-level attributes we touched.
lib.getAttrs (lib.unique (map (entry: lib.head entry.path) unsupported)) updated
// {
  cyberus-linux = {
    # Canary value for quick checks.
    version = lib.trivial.release;

    # Remove each unsupported attribute from its parent set.
    removeUnsupported = lib.updateManyAttrsByPath (
      map (entry: {
        path = lib.init entry.path;
        update = parent: removeAttrs parent [ (lib.last entry.path) ];
      }) unsupported
    );
  };
}
