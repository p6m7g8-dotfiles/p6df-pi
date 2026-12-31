# P6's POSIX.2: p6df-pi

## Table of Contents

- [Badges](#badges)
- [Summary](#summary)
- [Contributing](#contributing)
- [Code of Conduct](#code-of-conduct)
- [Usage](#usage)
  - [Aliases](#aliases)
  - [Functions](#functions)
- [Hierarchy](#hierarchy)
- [Author](#author)

## Badges

[![License](https://img.shields.io/badge/License-Apache%202.0-yellowgreen.svg)](https://opensource.org/licenses/Apache-2.0)

## Summary

TODO: Add a short summary of this module.

## Contributing

- [How to Contribute](<https://github.com/p6m7g8-dotfiles/.github/blob/main/CONTRIBUTING.md>)

## Code of Conduct

- [Code of Conduct](<https://github.com/p6m7g8-dotfiles/.github/blob/main/CODE_OF_CONDUCT.md>)

## Usage

### Aliases

- `pia` -> `command pi`
- `piac` -> `command pi --continue`
- `piap` -> `command pi --print`
- `piar` -> `command pi --resume`

### Functions

#### p6df-pi

##### p6df-pi/init.zsh

- `p6df::modules::pi::aliases::init(_module, _dir)`
  - Args:
    - _module
    - _dir
- `p6df::modules::pi::external::brews()`
- `p6df::modules::pi::home::symlinks()`
- `words pi = p6df::modules::pi::profile::mod()`

## Hierarchy

```text
.
├── init.zsh
├── README.md
└── share
    └── agent
        ├── keybindings.json
        └── settings.json

3 directories, 4 files
```

## Author

Philip M. Gollucci <pgollucci@p6m7g8.com>
