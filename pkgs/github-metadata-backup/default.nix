{ stdenv, pkgs, lib, fetchFromGitHub, ... }:

pkgs.rustPlatform.buildRustPackage rec {
  name = "github-metadata-backup";
  pname = "github-metadata-backup";
  version = "9cee3cbc9f8461bf52a2de8b79aa0b640fdc69d1";

  src = pkgs.fetchFromGitHub {
    owner = "0xb10c";
    repo = "github-metadata-backup";
    rev = version;
    sha256 = "sha256-md0z755+nJ00BzRAbsL3PJoRMSXYvmxEpiwhhbdMWfo=";
  };

  cargoHash = "sha256-2gAXpz52oPq544tepsityO7WY74EBDd4tOSEkDKxKEc=";

  # The tests build an octocrab client, which fails without any root CA
  # certificates. There are none in the sandbox by default.
  nativeCheckInputs = [ pkgs.cacert ];

  meta = {
    description = ''
      Download issues and pull-requests from the GitHub API and
      stores a backup as JSON files. Supports incremental updates.'';
    homepage = "https://github.com/0xb10c/github-metadata-backup";
    license = lib.licenses.mit;
  };
}
