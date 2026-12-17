#!/usr/bin/env bash
set -euo pipefail
cd "$1"
rm -rf dists
mkdir -p dists/stable/main/binary-amd64
apt-ftparchive packages pool > dists/stable/main/binary-amd64/Packages
gzip -9kf dists/stable/main/binary-amd64/Packages
apt-ftparchive \
  -o APT::FTPArchive::Release::Origin=l8db \
  -o APT::FTPArchive::Release::Label=l8db \
  -o APT::FTPArchive::Release::Suite=stable \
  -o APT::FTPArchive::Release::Codename=stable \
  -o APT::FTPArchive::Release::Architectures=amd64 \
  -o APT::FTPArchive::Release::Components=main \
  release dists/stable > dists/stable/Release
gpg --batch --yes --default-key "$2" --clearsign -o dists/stable/InRelease dists/stable/Release
gpg --batch --yes --default-key "$2" -abs -o dists/stable/Release.gpg dists/stable/Release
gpg --batch --yes --export "$2" > l8db.gpg
gpg --batch --yes --armor --export "$2" > l8db.asc
