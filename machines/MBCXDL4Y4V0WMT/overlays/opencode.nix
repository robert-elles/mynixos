# Overlay: bump opencode to 1.19.5 (not packaged in any nixpkgs revision;
# upstream went 1.18.35 -> 1.19.0 -> 1.19.3 -> 2.x, skipping 1.19.5).
#
# The pinned nixpkgs_opencode input (1.19.3) provides the derivation; we
# override version/src and the fixed-output node_modules hash (bun.lock
# differs between the two tags).
final: prev: let
  version = "1.19.5";
  src = final.fetchFromGitHub {
    owner = "anomalyco";
    repo = "opencode";
    tag = "v${version}";
    hash = "sha256-tmFnVEBsnLZNuBaSIt7rZYuBV4jf/Ccaq2a6AwjyCec=";
  };
in {
  opencode = prev.opencode.overrideAttrs (old: {
    inherit version src;
    # Rebuild node_modules from the 1.19.5 source; its fixed-output hash
    # changed because bun.lock differs from 1.19.3.
    passthru = (old.passthru or {}) // {
      node_modules = old.passthru.node_modules.overrideAttrs (nm: nm // {
        inherit version src;
        outputHash = "sha256-JLdeDli5XOza6QHHmkx5ZQ5VSz9iToPqAxlPTaHW36c=";
      });
    };
  });
}