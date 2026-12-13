# org.encroissant.app

Unofficial Flatpak packaging for [En Croissant](https://encroissant.org), a chess toolkit and GUI.

This repository only contains the packaging. It is not affiliated with the En Croissant project. The Flatpak repackages the official `amd64` deb release, so no source code of En Croissant is built here. Report problems in the application itself to the [upstream project](https://github.com/franciscoBSalgueiro/en-croissant). En Croissant is licensed under GPL-3.0.

## Install

No release has been published yet, because licensing questions and runtime tests are still open (see [docs/STATUS.md](docs/STATUS.md)). Until then, build the Flatpak yourself (see below). Pushing a tag that starts with `v` builds the bundle and attaches `en-croissant.flatpak` to a [release](../../releases). To install such a bundle:

```sh
flatpak install --user en-croissant.flatpak
flatpak run org.encroissant.app
```

Each release also contains `SHA256SUMS` and a signed build provenance attestation. Check a download with:

```sh
sha256sum --check SHA256SUMS
gh attestation verify en-croissant.flatpak --repo eskopp/org.encroissant.app.yml
```

Only `x86_64` is supported, because upstream publishes no Linux ARM64 build.

## Build

You need `flatpak-builder` and the GNOME 51 runtime and SDK from Flathub:

```sh
flatpak install flathub org.gnome.Platform//51 org.gnome.Sdk//51
flatpak-builder --user --install --force-clean build-dir org.encroissant.app.yml
flatpak run org.encroissant.app
```

## Sandbox

The app can use the network, Wayland and X11, audio, and GPU acceleration. It can create and use the folder `~/Documents/EnCroissant`. It has no other access to your files.

## Update to a new version

A daily workflow checks the upstream releases and opens a pull request with the new `url`, `sha256` and a new `<release>` entry in the metainfo. It never publishes a release by itself.

GitHub does not start the build for pull requests created by the built-in token. Open the pull request, click "Approve and run workflows", and merge it when the build is green. To publish a release afterwards, push a tag that starts with `v`. A tag with a hyphen, such as `v0.16.2-test.1`, becomes a pre-release.

To update by hand, change the `url` and the `sha256` of the deb in `org.encroissant.app.yml` and add a `<release>` entry to the metainfo. The build commands use a fixed file name and need no change.

## Pinned references

The workflows pin the build container (`build-flatpak.yml`) and the update checker container (`update.yml`) to image digests, and the metainfo pins the screenshot to a commit of the upstream site repository. Dependabot keeps the Actions current, but not these three. To refresh a container, look up the digest of its tag, for example:

```sh
docker buildx imagetools inspect ghcr.io/flathub-infra/flatpak-external-data-checker:latest
```

Replace the digest in the workflow, and let the pull request build confirm it.

## Documentation

- [docs/STATUS.md](docs/STATUS.md): open licensing questions and runtime tests
- [docs/SETUP.md](docs/SETUP.md): GitHub settings for the workflows, release tags and the policy for CI artifacts

## Sources

- Application: <https://github.com/franciscoBSalgueiro/en-croissant>
- Original packaging this fork started from: <https://github.com/GeorgLLehmann/org.encroissant.app.yml>
