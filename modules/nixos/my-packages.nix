{ inputs, config, pkgs, ... }:

let

    sbc = pkgs.callPackage (pkgs.fetchFromGitHub {
        owner = "laooree";
        repo = "sbc";
        rev = "8b7a2a0bf04ae6261ed61b5d309de2bc4388a13f1f2c5271253f37f48edf0da9";
        sha256 = "sha256-B5t5GBVLl4duow/UThdIWV13nagW6XoWf74I21Ynz1w=";
    }) {};

in

{

    environment.systemPackages = [
        sbc
    ];

}
