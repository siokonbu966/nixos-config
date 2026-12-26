{
  lib,
  fetchFromGitHub,
  buildGo127Module,
}: let
  version = "2026.12.2";
in
  buildGo127Module {
    pname = "cloudflared";
    inherit version;

    src = fetchFromGitHub {
      owner = "cloudflare";
      repo = "cloudflared";
      tag = version;
      hash = "sha256-wupswtS0u24O02DHMFqgRUuPObNW1ZG3FKsM4WoE2bA=";
    };

    vendorHash = "sha256-EL2tO5TddKnezZKDU9xkIeQH0POcsC0rGgu7q5AriDs=";

    ldflags = [
      "-s"
      "-w"
      "-X main.Version=${version}"
      "-X github.com/cloudflare/cloudflared/cmd/cloudflared/updater.BuiltForPackageManager=nix"
    ];

    # nixpkgs skips the test suite on Darwin as well (ICMP proxy and other
    # tests require sockets/permissions unavailable in the sandbox).
    doCheck = false;

    meta = with lib; {
      description = "Client for various Cloudflare services, including Tunnel, Access, and DNS over HTTPS";
      homepage = "https://github.com/cloudflare/cloudflared";
      license = licenses.asl20;
      mainProgram = "cloudflared";
      platforms = platforms.unix;
    };
  }
