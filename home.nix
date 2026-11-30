{ nixarchy, pkgs, ... }:

{
  # Nixarchy adds these preinstalls to the system profile.
  programs.nixarchy = {
    preinstallsExclude = [ "pinta" "cliamp" "libreoffice" ];
    apps = {
      cards.enable = false;
      checkmate.enable = false;
      hype.enable = false;
      monologue.enable = false;
    };
  };

  xdg.mime.defaultApplications = {
    "x-scheme-handler/mailto" = "omamail.desktop";
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "ai.storyteller.wordcraft.desktop";
    "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = "ai.storyteller.gridcraft.desktop";
  };

  home-manager.users.adamf = { config, lib, ... }: {
    imports = [ nixarchy.homeManagerModules.nixarchy ];

    home.enableNixpkgsReleaseCheck = false;
    home.stateVersion = "26.05";
    services.nixi.enable = false;

    home.packages = with pkgs; [
      bubblewrap
      codex
      devenv
      gridcraft
      localsend
      nodejs
      pdfcraft
      wordcraft
      nil
    ];

    xdg.configFile.hypr = {
      source = ./dotfiles/hypr;
      recursive = true;
    };

    xdg.desktopEntries.omamail = {
      name = "Omamail";
      exec = ''"${config.home.homeDirectory}/.local/bin/omamail-app" %u'';
      mimeType = [ "x-scheme-handler/mailto" ];
      noDisplay = true;
    };

    # zed settings;
    xdg.stateFile."omarchy/defaults/editor".text = "zeditor\n";
    programs.zed-editor = {
      enable = true;
      mutableUserSettings = true;
      userSettings = {
        project_panel.dock = "left";
        ui_font_size = 16;
        buffer_font_size = 15;
        theme = "Omarchy";
      };
    };

    # Nixarchy plugins
    programs.nixarchy = {
      enable = true;
      defaultPlugins = lib.mapAttrs
        (name: _: builtins.elem name [ "omacast" "hello-lock" "omamail" ])
        config.programs.nixarchy.defaultPluginSet;
      defaultPluginSet = {
        omacast = {
          id = "typecraft.omacast";
          placement = "";
          src = pkgs.fetchzip {
            url = "https://codeload.github.com/typecraft-dev/oma-cast/tar.gz/283fee52e37e20ae9a1dc4920b441e2a873a1bfb";
            extension = "tar.gz";
            hash = "sha256-0jxWWu4jyRUTGEJI/7EY45wfHq4Xzylrl5FiW2pbqgM=";
          };
        };
        hello-lock = {
          id = "hello-lock";
          placement = "";
          src = pkgs.fetchzip {
            url = "https://codeload.github.com/denonmaryland/hello-lock/tar.gz/f0de4c86cedbf192cdd390184f99d64f17d11719";
            extension = "tar.gz";
            hash = "sha256-AEUrBkpRg0t2UTuYioFfsRJ2nqin+lINC1wxxmY98eE=";
          };
        };
        omamail = {
          id = "omamail";
          src = pkgs.fetchzip {
            url = "https://codeload.github.com/huacnlee/omamail/tar.gz/031462561b4e36f7f19ac8242727ad281c10e82f";
            extension = "tar.gz";
            sha256 = "1r55ylw9zg9r2zj2phhics4m1ib35yiaz5jw1zmq547xlbv1nil1";
          };
        };
      };
    };
  };
}
