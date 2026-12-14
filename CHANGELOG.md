# Changelog

All notable changes to the pyOpenMS Docker image.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [3.7.0]

### Changed

- Update the bundled pyOpenMS from 3.6.0 to the official Linux amd64
  `3.7.0.dev20261213` nightly wheel. Pin the wheel by SHA-256 and enable
  streaming Bruker timsTOF acquisitions and selected MS1 frame reads.
- Check `BrukerTimsFile.transform()` and the required frame and MS2 controls
  in the final runtime image.

## [3.6.0] - 2026-11-20

### Changed

- Update pyOpenMS from 3.5.0 to 3.6.0.
- Install the official binary pyOpenMS wheel and verify that `BrukerTimsFile`
  can be instantiated in both the builder and final runtime stages.

## [3.5.0] - 2026-10-08

### Added

- Add a pyOpenMS 3.5.0 image built with Miniforge 26.1.1-2 and Ubuntu 24.04.
- Include Matplotlib and Seaborn for compatibility with the legacy image.
- Publish the image for `linux/amd64`, the architecture available for pyOpenMS
  3.5.0 in Bioconda.
- Configure publication to the Boutros Lab GitHub Container Registry.
