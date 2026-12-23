# starship

[zim module](https://github.com/zimfw/zimfw) for [starship](https://starship.rs)

## Features

- Starship prompt (`starship init zsh`), cached instead of evaluated on every
  shell start
- Completion for `starship`

## Install

Add it to `~/.zimrc`, then run `zimfw install`:

```zsh
zmodule muchobien/zim-modules --root starship
```

Installed through mise or asdf works too, even when only their shims are on
`PATH`: the module finds the real binary with `mise which` / `asdf which`.

The init script is cached in `starship-init.zsh` in the module's directory. It
and the completion are generated again whenever starship, its path or the module
change.
