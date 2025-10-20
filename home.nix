{ config, pkgs, unstable, ... }:

{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "nixos";            # Replace with your username
  home.homeDirectory = "/home/nixos"; # Replace with your username

  home.packages = with pkgs; [
   cmake
   nodejs_24
   (python3.withPackages (ps: with ps; [
     numpy
     pandas
     dill
     requests
     matplotlib
     scipy
     jupyter
     jupyterlab
     seaborn
     xlib
     tld
     lxml
     epc
     sexpdata
     six
     inflect
     pyqt6
     pyqt6-sip
     pyqt6-webengine
     qrcode
     pymupdf
     libreoffice
     python-lsp-server
   ]))


  ];

  programs.emacs = {
   enable = true;
   package = pkgs.emacs;
   extraPackages = (
     epkgs: with unstable.emacsPackages;
       [
        vterm
        zmq
        treesit-auto
        treesit-grammars.with-all-grammars
        lsp-bridge
        pdf-tools
        (eaf.withApplications [ eaf-browser eaf-pdf-viewer ])
       ]
   );
  };



  # This value determines the Home Manager release that your
  # configuration is compatible with.
  home.stateVersion = "25.05";  # Don't change this
}
