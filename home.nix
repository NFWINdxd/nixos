{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    inputs.nixvim.homeManagerModules.nixvim
    inputs.hermes-agent.homeManagerModules.default
  ];

  config = {
    home.file.".config/hypr/hyprland.lua".text = builtins.readFile ./hyprland.lua;

    programs.home-manager.enable = true;

    home.stateVersion = "26.11";
    home.username = "nfwin";
    home.homeDirectory = "/home/nfwin";

    programs.hermes-agent.enable = true;

    services.hermes-agent = {
      enable = true;
      gateway.enable = true;
      settings = {
        model = {
          provider = "custom";
          base_url = "http://127.0.0.1:11434/v1";
          default = "deepseek-v4-9b";
          context-length = 65536;

          display = {
            compact = true;
            personality = "uwu";
          };
          memory = {
            memory_enabled = true;
            user_profile_enabled = true;
          };
          toolsets = ["all"];
          terminal = {
            backend = "local";
            time.out = 180;
          };
        };
      };
    };

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {
        nr = "sudo nixos-rebuild switch --flake /etc/nixos#nfwin";
        hyprland = "Hyprland";
        c = "clear";
      };

      history = {
        size = 100000;
        ignoreAllDups = true;
      };
    };

    programs.nixvim = {
      enable = true;

      colorschemes.rose-pine.enable = true;
      plugins.lualine.enable = true;
      plugins.neo-tree.enable = true;
    };
  };
}
