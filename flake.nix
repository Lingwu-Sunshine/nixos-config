{
  # 文件描述，随便写，或者不写也可以
  description = "Lan Tian's NixOS Flake";

  # 输入配置，即软件源
  inputs = {
   # Nixpkgs，即 NixOS 官方软件源
   nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";

   nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

   #home-manager, used for managing user configuration
   home-manager =
     {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
     };
  };

  # 输出配置，即 NixOS 系统配置
  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... }@inputs: #{
   # 定义一个名为 nixos 的系统
   let
     system = "x86_64-linux";
     pkgs    = nixpkgs.legacyPackages.${system};
     unstable = nixpkgs-unstable.legacyPackages.${system};
   in
     {
      #  nixosConfigurations."nixos" = nixpkgs.lib.nixosSystem {
      #  system = "x86_64-linux";
      nixosConfigurations =
       {
         nixos = nixpkgs.lib.nixosSystem
        {
         inherit system;
         specialArgs = { inherit unstable; };
         modules = [
           home-manager.nixosModules.home-manager
           ./configuration.nix
           #   ./configuration.nix
           {
             home-manager.useGlobalPkgs = true;
             home-manager.useUserPackages = true;
             home-manager.extraSpecialArgs = { inherit unstable; };
             home-manager.users.nixos = import ./home.nix;
             system.configurationRevision = nixpkgs.lib.mkIf (self ? rev) self.rev;
           }
         ];
        };
       };
     };
  # 你也可以在同一份 Flake 中定义好几个系统，NixOS 会根据主机名 Hostname 决定用哪个

  # nixosConfigurations."nixos2" = nixpkgs.lib.nixosSystem {
  #   system = "x86_64-linux";
  #   modules = [
  #     ./configuration2.nix
  #   ];
  # };
}
  # }
