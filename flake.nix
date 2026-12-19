{
  description = "Facile Studio marcel-backoffice";

  inputs.studio.url = "git+https://forge.facile.studio/FacileStudio/studio.nix?ref=refs/tags/v0.9.0";

  outputs =
    { studio, ... }:
    studio.lib.mkProject {
      name = "marcel-backoffice";
      root = ./.;
      packages = pkgs: {
        backoffice = studio.lib.mkBunServer {
          inherit pkgs;
          name = "marcel-backoffice";
          root = ./.;
          appRel = ".";
        };
      };
      imageApps = [ "backoffice" ];
      imageConfig.backoffice = {
        name = "marcel-backoffice";
        port = 3000;
      };
      filetConfig.ignore = [
        ".git"
        "result"
        "result-*"
        ".env"
        ".direnv"
        "node_modules"
        "build"
        ".next"
        "dist"
        ".lighthouseci"
      ];
    };
}
