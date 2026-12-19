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
  version = "0-unstable-2026-12-17";

  src = fetchFromGitHub {
    owner = "mstange";
    repo = "samply";
    rev = "0827c70836c30697aca6adec0c038ed9e2fe78a1";
    hash = "sha256-KkG088vTGKtqOMBoBe+4GrKlyy1arUEWaCgWD/KFzQs=";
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
