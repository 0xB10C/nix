{
  lib,
  rustPlatform,
  pkg-config,
  sqlite,
  zstd,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "samply";
  version = "0-unstable-2026-12-15";

  src = fetchFromGitHub {
    owner = "mstange";
    repo = "samply";
    rev = "0f381401ef3d62fef2c4e1e46fbe0f3d3d9f9b9a";
    hash = "sha256-+ujY5GatqQqqv09G6XoMb38ORt88gdAkMOescNcVN7c=";
  };

  cargoHash = "sha256-Jn/iihxhCbWJCGcP2AuR588p5bY+DFD9iz7T7cn/e9o=";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ sqlite zstd ];

  meta = {
    description = "Command line profiler for macOS and Linux";
    homepage = "https://github.com/mstange/samply";
    license = with lib.licenses; [
      asl20
      mit
    ];
    maintainers = [ ];
    mainProgram = "samply";
  };
})
