# Mazewar

<!-- markdownlint-disable MD013 MD033 -->
<p>
  <img align="left" hspace="20" src="docs/images/mazewar-icon.png" width="147" alt="Mazewar project icon: a neon first-person maze arena" />
  <a href="#requirements"><img alt="Platform: macOS 14+" src="https://img.shields.io/badge/apple-macOS%2014%2B-lightgrey?logo=apple&amp;logoColor=white" /></a>
  <a href="https://github.com/stephenlclarke/mazewar/actions/workflows/ci.yml?query=branch%3Amain"><img alt="CI" src="https://github.com/stephenlclarke/mazewar/actions/workflows/ci.yml/badge.svg?branch=main" /></a>
  <a href="https://github.com/stephenlclarke/mazewar/actions/workflows/codeql.yml?query=branch%3Amain"><img alt="CodeQL" src="https://github.com/stephenlclarke/mazewar/actions/workflows/codeql.yml/badge.svg?branch=main" /></a>
  <a href="https://github.com/stephenlclarke/mazewar/actions/workflows/docs.yml?query=branch%3Amain"><img alt="Documentation" src="https://github.com/stephenlclarke/mazewar/actions/workflows/docs.yml/badge.svg?branch=main" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Quality Gate Status" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=alert_status" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Coverage" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=coverage" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Bugs" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=bugs" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Code Smells" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=code_smells" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Security Rating" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=security_rating" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Maintainability Rating" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=sqale_rating" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Duplicated Lines" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=duplicated_lines_density" /></a>
  <a href="https://sonarcloud.io/summary/new_code?id=stephenlclarke_mazewar"><img alt="Lines of Code" src="https://sonarcloud.io/api/project_badges/measure?project=stephenlclarke_mazewar&amp;metric=ncloc" /></a>
  <img alt="Repo Visitors" src="https://visitor-badge.laobi.icu/badge?page_id=stephenlclarke.mazewar" />
</p>
<br clear="left" />
<br>
<!-- markdownlint-enable MD033 -->

Mazewar is a native macOS SwiftUI remake of the retained 1986 Unix/X11 MazeWar source. It uses the original fixed 32×16 Alto maze bitmap, a first-person perspective, top-down position map, scorecard, side peeking, and the source game's one-second shot and scoring rules.

## Requirements

- macOS 14 or later
- Swift 6.0 or later

## Build and run

```sh
swift build
swift test
./script/build_and_run.sh
```

The app captures the original movement keys whenever its window is frontmost; the Mazewar menu and visible controls offer equivalent mouse access:

- `A`: about face
- `S`: turn left
- `D`: move forward one maze square
- `F`: turn right
- `Space`: move backward one maze square
- `[` / `]`: peek left / right around an open corner
- `R`: fire
- `N`: reset the local game

`Command-Q` is the macOS equivalent of the historical `Q` exit key. Firing immediately costs one point. A shot delivered after one second costs the target five points and respawns them; a confirmed hit leaves the shooter ten points ahead overall.

Start a Nearby Session to use local peer discovery. Peers exchange position, shot, and hit messages, while preserving the legacy game's delayed shot resolution. The app deliberately does not attempt to interoperate with the historical UDP protocol retained under `original/`.

## Documentation

The [DocC developer documentation][mazewar-docs] covers arena geometry,
movement, viewpoints, scoring, keyboard controls, and peer-message models.

[mazewar-docs]: https://stephenlclarke.github.io/projects/mazewar/

Build the same static documentation locally with `make docs`.

## Quality workflow

```sh
make coverage-check
make sonar
```

`make coverage` writes `coverage.lcov` and converts it to SonarQube generic `coverage.xml`; `make sonar` refuses to scan without that report. The SonarCloud project key is `stephenlclarke_mazewar`.

## Legacy source

The original C/X11 implementation, fixed maze bitmap, and historical networking code live in [`original/`](original) as a preserved reference. The Swift package is a separate native implementation and does not compile or link that source.

## License

New Swift sources are MIT licensed. The retained historical source has its original Digital Equipment Corporation, Xerox, and X Consortium notices; see [LICENSE](LICENSE).

<!-- markdownlint-enable MD013 -->
