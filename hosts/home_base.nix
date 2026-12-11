{
  lib,
  pkgs,
  osConfig,
  ...
}: {
  home = {
    username = "james";
    homeDirectory = lib.mkMerge [
      (lib.mkIf pkgs.stdenv.hostPlatform.isLinux "/home/james")
    ];
    stateVersion = "23.11";
  };

  home.packages = with pkgs; [
    # development
    github-cli
    just
    nix-prefetch-github
    sops
    sshuttle

    # quality of life
    btop
    croc
    unzip
    wget
  ];

  programs = {
    gpg.enable = true;
    zoxide.enable = true;

    bash = {
      enable = true;
      initExtra = ''
        export PATH="$PATH:/home/james/.local/share/JetBrains/Toolbox/scripts"
        source /var/lib/env_vars
      '';
    };

    claude-code = {
      enable = true;
      context = ./../text/CLAUDE.md;
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
    };

    direnv = {
      enable = true;
      enableBashIntegration = true;
      nix-direnv.enable = true;
    };

    git = {
      enable = true;
      settings = {
        user = {
          name = "Jamalam";
          email = "james@jamalam.tech";
        };
        aliases = {
          cp = "cherry-pick";
        };
        pull.rebase = "true";
        advice.detachedHead = "false";
      };

      signing = {
        key = "B1B22BA0FC39D4B422405F55D86CD68E8DB2E368";
        signByDefault = true;
      };
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      includes = [osConfig.sops.secrets.extra-ssh-config.path];
    };
  };

  services = {
    gpg-agent = {
      enable = true;
      pinentry.package = pkgs.pinentry-gnome3;
    };
  };
}
