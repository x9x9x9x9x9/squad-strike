# Notes for Claude (and other AI coding assistants)

Claude Code reads this file automatically when it opens the repository. People
read it too: it is the short version of how this project is built, tested and
released. Details live in the linked docs; this file only points at them.

## What this is

Squad Strike for Melee PC: a native PC/Android/iOS/browser port of Super Smash
Bros. Melee, built on the melee decompilation, with Squad Strike, online play,
SD Remix characters and other additions. See [README.md](README.md).

- `src/melee`, `src/sysdolphin`: the decompiled game (C11, GNU dialect).
- `src/pc`: the PC platform layer (launcher, input, audio, netplay, settings).
- `extern/aurora`: the GameCube graphics/SDK emulation layer.
- Architecture: [docs/architecture.md](docs/architecture.md).
  Style rules: [CODING_STYLE.md](CODING_STYLE.md).

**No game data is in this repository, and none may be added.** The game runs
from a disc image the player supplies (`build/melee <disc.iso>`). Never commit
disc files, extracted `.dat`/`.usd` files, or anything copied out of the DOL.

## Building

Full instructions: [docs/building.md](docs/building.md). In short:

```sh
python3 tools/preflight.py        # checks the toolchain, prints fixes
cmake -B build -G Ninja
ninja -C build
build/melee path/to/disc.iso
```

- GCC is required (the game code uses `scalar_storage_order("big-endian")`,
  which only GCC implements). Clang will not work.
- The first configure downloads aurora's prebuilts (Dawn, SDL3, nod) from
  GitHub. If the sandbox you run in cannot reach github.com/codeload, a local
  build is not possible there: push to a branch and let CI build it instead.
- Every push to any branch is built for every platform by
  `.github/workflows/build.yml`; the artifacts are attached to the run.

Quick checks that need no full build:

```sh
python3 tools/compile_check.py <file-or-dir>   # syntax-check with the build's flags
python3 tools/check_style.py                    # formatting and banned types
```

## Testing and debugging

- Unit tests: `ninja -C build unit_tests && ctest --test-dir build -L melee`.
  See [docs/testing.md](docs/testing.md).
- Running the game without a person at the controls (headless boxes, Xvfb):
  `MELEE_BOOT_SCENE=vs` boots straight into a match, `MELEE_KEY_FIFO=<path>`
  feeds keyboard input from a FIFO, `MELEE_EXIT_AFTER_FRAMES=<n>` ends the run.
  `MELEE_BACKEND=opengles` works where no Vulkan driver is available.
- `MELEE_HITBOX_LOG=1` logs every hitbox a fighter creates (move, frame,
  damage, size) and every action-state change, to stdout. Useful for checking
  frame data in-game.
- `MELEE_SD_REMIX=1` with `MELEE_SDREMIX_DIR=<dir>` loads SD Remix fighters;
  `tools/fetch_sdremix.sh DEST` downloads the pinned, hash-checked files.
- All diagnostic variables: [docs/debugging.md](docs/debugging.md). The
  authoritative list is
  `grep -rho 'getenv("\(MELEE\|AURORA\)_[A-Z0-9_]*")' src extern/aurora/lib`.
- PC-only code inside the decompiled game goes under `#ifdef TARGET_PC`, so
  the game files stay comparable with the upstream decompilation.

## Branches and releases

- Work happens on `dev`. `master` is the release branch.
- **Every push to `master` publishes a release** named by the `VERSION` file,
  replacing an existing release of the same name. Only push to `master` when
  the maintainer asks for a release. Put `[skip ci]` in the message of a
  documentation-only push to `master` so it does not rebuild the release.
- To release: bump `VERSION` on `dev`, then fast-forward `master` to `dev`.

## Working on this with Claude

Nothing beyond this file is needed: clone the repository (or attach it to a
Claude Code session), and Claude reads this file and the docs it links. Bring
your own legally obtained Melee disc image to run the game.
