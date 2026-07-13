# Changelog

Notable changes to `purescript-lua-ngx` (PureScript bindings to the OpenResty
`ngx_http_lua` API, targeting Lua 5.1) are recorded here. The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and entries are
assembled from fragments in `changelog.d/` with
[scriv](https://scriv.readthedocs.io/) on each release.

<!-- scriv-insert-here -->

<a id='changelog-v0.3.0'></a>
## v0.3.0 - 2026-07-13

### Added

- `scripts/run`: an OpenResty demo runner that serves the compiled dist under
  `content_by_lua`.

### Changed

- Migrated to the new spago (`spago.yaml` + the published Lua package set) and
  fixed the push-CI trigger so it runs on `main`.

- `say` and `Lua.Ngx.Http.Status.set` are backed by `EffectFn1` foreigns
  (`sayImpl`, `setImpl`) behind thin public wrappers; the public API is
  unchanged. A saturated `say s` / `set st` in compiled code is now a single
  direct Lua call with no per-call thunk allocation (previously two calls
  and a fresh closure per invocation).

## v0.2.0 - 2024-04-16

### Changed

- Refreshed the flake and dependencies for the current toolchain.

## v0.1.0 - 2023-03-31

### Added

- Initial PureScript bindings to the OpenResty / `ngx_http_lua` API for the Lua
  target.

<!-- scriv-end-here -->
