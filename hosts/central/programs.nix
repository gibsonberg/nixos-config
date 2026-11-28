{ config, pkgs, inputs, ... }:

{
  #############################################################
  #                                                           #
  # Central-specific system-level programs to be installed.   #
  #                                                           #
  #############################################################

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    fastfetch
  ];

  # Docker
  virtualisation.docker = {
    enable = true;
  };

  # Solaar
  # hardware.logitech.wireless.enable = true; # Necessary for solaar
  # Set Solaar to automatically launch on startup -- apply dpi settings
  # shitty version of this https://github.com/nix-community/home-manager/issues/3447#issuecomment-1328294558
  #environment.etc."xdg/autostart/solaar.desktop".source = (pkgs.solaar + "/share/applications/solaar.desktop");

}
