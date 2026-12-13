# Status

No regular release has been published. Releases wait for the open licensing questions and the runtime tests below.

## Open licensing questions

This is a technical summary, not legal advice.

1. **License of the packaging files.** Undecided. The repository has no LICENSE file yet. The maintainers need to agree on one.
2. **Corresponding source for the GPL-3.0-only application.** The bundle contains the official deb, which is GPL object code. A plain GitHub source archive of the upstream tag does not contain everything the deb was built from:
   - 782 crates from crates.io and 4 git dependencies in `src-tauri/Cargo.lock` (among them `aix-chess-compression`, `duckdb-rs` and a `vampirc-uci` fork, each at a fixed revision)
   - the npm packages in `pnpm-lock.yaml`
   - the DuckDB extension `aixchess.duckdb_extension`, which the upstream build downloads as a prebuilt binary from the `aix` repository (GPL-3.0). The extension in the 0.16.2 deb is identical to the release `dev-13ea5fd`.
3. **Components with other licenses** in the deb:
   - ChessQ model weights, PolyForm Noncommercial 1.0.0 (non-commercial use only; the notice must stay with the file)
   - DINOv2 encoders, Apache-2.0
   - 24 sound files in `sound/` without any license or credit file
   - third-party notices for the Rust and npm dependencies; upstream ships no overview
4. **License field in the metainfo.** It says `GPL-3.0-only`, which is incomplete because of the components above.

Ways to handle distribution, to be decided:

- **A.** Publish no binaries. The repository holds the manifest and the build instructions, and every user fetches the official deb during the build.
- **B.** Publish releases with a complete source package (upstream tag, vendored crates, git dependencies, the `aix` source of the matching commit, npm sources, build recipe), a third-party license overview and the license texts inside the bundle.
- **C.** Publish releases with a written offer for the source according to GPL section 6(b), which binds the offerer for three years.

## Runtime tests

Done:

- Build, install and start of the bundle, locally and in CI (smoke test under a virtual display)
- Exported desktop file, icons and metainfo; validation with `appstreamcli` and `desktop-file-validate`
- `encroissant://` links reach the app (the desktop file passes `%u`)

Not done, needs a person at the keyboard:

- Install an engine (Stockfish) and run an analysis, and add a custom UCI engine
- Open a PGN from `~/Documents/EnCroissant` and from another folder (file chooser portal)
- Save or export a PGN to both places
- Download a database, open it, search a position
- Import games from Lichess and Chess.com
- Restart the app and check that tabs, engines and databases persist
- Sound, Wayland and X11 sessions

The warning `Failed to run OS command xdg-mime` at startup is harmless. The sandbox has no `xdg-mime`, and the scheme is registered by the exported desktop file.
