# Elixir Heroku Recomp

Reproducing what happens when compile code, move it and then run it. The code
recompiles.

This is with elixir 1.15.

Reproduce this by cloning the repo and running `./recomp.sh`.

To reproduce my environment exactly, use [`devenv`](https://devenv.sh). Simply
clone the repo, cd into the repo dir, and run `direnv allow`, followed by
`./recomp.sh`.

The fix is confirmed by running:

`./recomp.sh --no-compile`

Which is confirmed in this issue:
<https://github.com/elixir-lang/elixir/issues/13241>

## Phoenix

There's also a minimal phoenix project, which can run with `./recomp_phx.sh`.

## Dependencies

- <https://direnv.net>
- <https://devenv.sh>
