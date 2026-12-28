#!/bin/sh
# Prints the Homebrew cask for a release: sh dev/cask.sh OWNER/REPO VERSION SHA256
set -eu
[ $# -eq 3 ] || { echo "usage: sh dev/cask.sh OWNER/REPO VERSION SHA256" >&2; exit 2; }
cat <<CASK
cask "sanguine" do
  version "$2"
  sha256 "$3"

  url "https://github.com/$1/releases/download/v#{version}/Sanguine-#{version}-arm64.zip"
  name "Sanguine"
  desc "Calm, quick launcher"
  homepage "https://github.com/$1"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Sanguine.app"

  uninstall quit: "dev.alamaftab.sanguine"

  zap trash: "~/.config/sanguine"
end
CASK
