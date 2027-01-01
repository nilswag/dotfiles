{ lib, config, ...}:

let
  xdgConfigs = [
    "hypr"
  ];
in {
    home.username = "nils";
    home.homeDirectory = "/home/nils";

    xdg.configFile = lib.genAttrs xdgConfigs (name: {
      source = config.lib.file.mkOutOfStoreSymlink
        "${config.home.homeDirectory}/dotfiles/${name}";
    });

    programs.git = {
      enable = true;
      settings = {
        user.name = "nilswag";
        user.email = "nilswagemaker05@icloud.com";
        init.defaultBranch = "main";
      };
    };

    home.stateVersion = "26.11";
  }
