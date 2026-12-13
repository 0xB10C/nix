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
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub {
    owner = "mstange";
    repo = "samply";
    rev = "478d863d35e2917ddc3a555794a061cae13ec546";
    hash = "sha256-c8THY2bUmUnCtgzzfAJTa3aJn2AXobIA8/Iq33OfNQw=";
  };

  cargoHash = "sha256-pncRQ0ZCw7ZUZvxZ9mSaZA8kOrvM1oQwHAG+6eQ6K0c=";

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
