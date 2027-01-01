{ lib, ...}:

let
  configs = [
    "hypr"
  ];
in {
    programs.git = {
      enable = true;
      settings = {
        user.name = "nilswag";
        user.email = "nilswagemaker05@icloud.com";
        init.defaultBranch = "main";
      };
    };

    xdg.configFile = lib.genAttrs configs (name: { source = ../. + "/${name}"; });

    home.stateVersion = "26.11";
  }
