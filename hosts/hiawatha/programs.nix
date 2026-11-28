{ config, pkgs, inputs, ... }:

{
  #############################################################
  #                                                           #
  # Riverview-specific system-level programs to be installed. #
  #                                                           #
  #############################################################

  # Install firefox.
  programs.firefox.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    wl-clipboard

    # alpaca # local LLM client
    solaar # Logitech unifying receiver client

    # Zen Browser
    # Remove with flake once nixpkgs packages this
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Camera mounting utilities
    # https://discourse.nixos.org/t/mounting-of-camera-not-working-gphoto2-canon-camera/24038/6
    libgphoto2
    gphoto2
    gphoto2fs

    # Photo editing
    darktable
  ];

  # Solaar
  hardware.logitech.wireless.enable = true; # Necessary for solaar
  # Set Solaar to automatically launch on startup -- apply dpi settings
  # shitty version of this https://github.com/nix-community/home-manager/issues/3447#issuecomment-1328294558
  environment.etc."xdg/autostart/solaar.desktop".source = (pkgs.solaar + "/share/applications/solaar.desktop");

  # Gphoto2 for mounting camera file system
  programs.gphoto2.enable = true;

  # SSH Host Settings
  programs.ssh = {
    extraConfig = ''
      Host central
        Hostname 192.168.4.21
        Port 22
        User gibson
    '';
  };

}
