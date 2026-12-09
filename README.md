# MyRPGPlayer

Personal iOS RPG Maker game player for iPhone and iPad. This project is an unofficial modified version of Empo. Mateo M. did not make, approve, or support this version.

[Windows ???????????????????](docs/personal-ios.md)

## Table of contents

- [Highlights](#highlights)
- [Status](#status)
- [How it works](#how-it-works)
- [Importing games](#importing-games)
- [Contributing](#contributing)
- [License](#license)
- [Credits](#credits)

## Highlights

- Plays games made for RGSS1 (XP), RGSS2 (VX), RGSS3 (VX Ace), modern mkxp-z forks, PSDK, and RPG Maker MV and MZ.
- **Seven Ruby versions in one app.** The app includes Ruby 1.8, 1.9, and 3.1 for RPG Maker games, and Ruby 2.5, 3.0, 3.2, and 3.3 for PSDK games. Each game runs on the version it was written for. Newer Pokemon Essentials games that ship a `ruby300.dll` run on Ruby 3.1, and the launcher rewrites their older syntax as needed. See [`ios/Empo/docs/multi-ruby.md`](ios/Empo/docs/multi-ruby.md).
- Imports games from folders or archives (`.zip`, `.7z`, `.rar`, JoiPlay's `.jgp`, self-extractable `.exe`).
- On-screen D-pad and action buttons you can move and resize. Layouts can differ per game and per screen orientation.
- Pause and resume from the library.
- Library with sort, search, grid/list views, and bulk delete.

## Status

Personal iOS build for sideloading from Windows. The manual **MyRPGPlayer iOS** workflow builds the IPA and retains it as a private artifact for three days. See the [Windows installation and development guide](docs/personal-ios.md).

### Limitations

- **One game per session on iPhone and iPad.** After you exit a Ruby game (RPG Maker XP, VX, VX Ace or PSDK), close MyRPGPlayer from the app switcher and reopen it to start a different one. MV and MZ games do not have this limit. This limit stays until Ruby can clear its state reliably. See [`ios/Empo/docs/multi-session.md`](ios/Empo/docs/multi-session.md).
- **Ogg and Theora movies only.** The engine skips MP4 and other formats without a message.
- **Windows-only code.** Some games call Windows functions that the engine's `win32_wrap.rb` does not copy. Those games can fail to load some files.

## How it works

```text
cores/                 One folder per core: its release pin, bridge, and framework build
ios/Empo/              The app (SwiftUI + UIKit for touch controls)
ios/Dependencies/      The downloaded core releases and ANGLE
docs/                  Notes on the harder parts
```

The [documentation site](https://empo.mateo.sh/) covers the rest: how to
install and play, what game developers can ship with a game, and how the harder parts of the
app work. The source is in [`docs/`](docs/README.md). To read it in a browser locally, run:

```sh
bun install
bun run docs:dev
```

## Importing games

Open the library?s import picker and select a local game folder or archive.

- Desktop RPG Maker folder with its original data and resources.
- PSDK folder with Game.rb and Game.yarb.
- ZIP, 7z, RAR, JoiPlay archives, and supported self-extracting EXE files.

The player detects the engine and copies the game into its local storage. For titles that require shared RPG Maker assets, import the corresponding RTP in Settings.

## Contributing

See the [development guide](docs/personal-ios.md) for the personal iOS build and [upstream notes](CONTRIBUTING.md) for the source layout and inherited conventions.

## License

Copyright (C) 2026 Mateo M.

The code is under the [GPLv3](LICENSE), with [additional terms](ADDITIONAL-TERMS.md) that GPLv3 section 7 permits. If you publish a copy or a fork of Empo:

- Keep the text "Empo, Copyright (C) 2026 Mateo M., https://github.com/mateo-m/empo-app" on the licenses or credits screen of the app.
- Do not say or imply that you wrote Empo, in the app, in a store listing, or on a website.
- Use your own name and icon. The Empo name and logo are not under the GPL. See [`TRADEMARKS.md`](TRADEMARKS.md).
- Give each user the source code of the build that they got. The GPL does not permit closed-source libraries, such as ad SDKs, in the app.

The documentation is under [CC BY-NC-SA 4.0](LICENSE-DOCS.md). Versions before this change are under [GPLv2+](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html). The engine, [mkxp-z](https://github.com/mkxp-z/mkxp-z), is under GPLv2+. The app shows the full dependency and font license set at **Settings → Open-source licenses**.

## Credits

- [Ancurio](https://github.com/Ancurio) for the original [mkxp](https://github.com/Ancurio/mkxp) engine.
- The [mkxp-z contributors](https://github.com/mkxp-z/mkxp-z/graphs/contributors) for keeping it alive on desktop.
- [JoiPlay](https://github.com/joiplay) for the [Ruby 1.8 cross-compilation work](https://github.com/joiplay/ruby) and the multi-Ruby dispatch model their RPG Maker plugin uses.
- [white-axe](https://github.com/white-axe) for [PR #304](https://github.com/mkxp-z/mkxp-z/pull/304), the Ruby 3.1 syntax-transform patches that mkxp-z-apple-mobile applies to its 3.1 build.
- [MGC](https://www.save-point.org/thread-3151.html) for the original H-Mode7 RPG Maker XP plugin. The [native port](https://github.com/mateo-m/hmode7-apple-mobile) re-implements it on mkxp-z's `Bitmap` and `Table` APIs.
- [Splendide Imaginarius](https://github.com/Splendide-Imaginarius) for the `win32_wrap.rb` extensions that keep Windows-only RPG Maker games loading on non-Windows targets.
