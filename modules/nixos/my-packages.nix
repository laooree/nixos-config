{ inputs, config, pkgs, ... }:

let

    sbc = pkgs.callPackage (pkgs.fetchFromGitHub {
        owner = "laooree";
        repo = "sbc";
        rev = "0563d19b3b3d781750321eb164d8446e984d517eaa2b5661a19c2a06724bf476";
        sha256 = "sha256-2x8dcEbtN4Aw4WTxbdrMof5k9AvLKie8SDBN3HcVSy0=";
    }) {};

in

{

    environment.systemPackages = [
        sbc
    ];

}
