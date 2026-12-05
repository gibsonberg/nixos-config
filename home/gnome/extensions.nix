{ config, pkgs, ... }:

{
  ##########################################
  #                                        #
  # Install and configure GNOME Extensions #
  #                                        #
  ##########################################

  # Install extension packages
  home.packages = with pkgs; [
    gnomeExtensions.blur-my-shell
    gnomeExtensions.clipboard-indicator
    gnomeExtensions.lock-keys-2
    gnomeExtensions.dash-to-dock
    gnomeExtensions.solaar-extension
  ];

  dconf.settings = {
    "org/gnome/shell" = {
      # Enable Extensions
      disable-user-extensions = false;
      enabled-extensions = with pkgs.gnomeExtensions; [
        blur-my-shell.extensionUuid
	      clipboard-indicator.extensionUuid
      	lock-keys-2.extensionUuid
	      dash-to-dock.extensionUuid
      ];
    };
    
    # Configure extensions
    ### Lock Keys
    "org/gnome/shell/extensions/lockkeys" = {
      capslock-notification = "osd";
      capslock-indicator = "when-active";
      numlock-notification = "osd";
      numlock-indicator = "when-active";
    };
    ### Blur My Shell
    # I don't know how to properly define pipelines in nix so
    # just make sure you manually update Liquid Glass
    # settings as follows:
    # - Luminosity > Shift Brightness = -0.50
    # - Liquid Glass > Blur Radius = 10
    "org/gnome/shell/extensions/blur-my-shell/panel" = {
      blur = true;
      pipeline = "pipeline_liquid_glass";
      style-panel = 2; # Dark background
      override-background = true; # Allow for line below
      override-background-dynamically = true; # Panel becomes black when windows near
      corner-radius = 15;
      static-blur = false; # Ensure switching workspaces looks like it flows nicely
      unblur-in-overview = true; # Fade liquid glass out in overview
    };
    "org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
      blur = true;
      pipeline = "pipeline_liquid_glass";
      style-dash-to-dock = 2;
      static-blur = false;
    };
    "org/gnome/shell/extensions/blur-my-shell/popup" = {
      blur = true;
      pipeline = "pipeline_liquid_glass";
      style-popup = 2;
      static-blur = false;
    };
    "org/gnome/shell/extensions/blur-my-shell/appfolder" = {
      blur = true;
      pipeline = "pipeline_liquid_glass";
      blur-behind-folders = false;
    };
    "org/gnome/shell/extensions/blur-my-shell/overview" = {
      pipeline = "pipeline_default";
    };
    # Old BMS config
    #"org/gnome/shell/extensions/blur-my-shell/panel" = {
    #  blur = false;
    #};
    #"org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
    #  blur = false;
    #};
    ### Dash to Dock
    "org/gnome/shell/extensions/dash-to-dock" = {
    # Turning off the below options for liquid glass aesthetic
    #  custom-background-color = true;
    #  background-color = "rgb(0,0,0)";
      click-action = "previews";
      show-mounts = false;
    }; 
  };
}
