# ShapeScript for Zed

Syntax highlighting, bracket matching, auto-indentation, and code outline for [ShapeScript](https://shapescript.info/) (`.shape`) files in [Zed](https://zed.dev/).

## Local Development & Testing

Zed loads Tree-sitter grammars by checking out the git commit specified in `extension.toml` and compiling `src/parser.c` (+ `src/scanner.c`) to WebAssembly.

### 1. Generate & commit the Tree-sitter parser

```bash
brew install tree-sitter-cli
cd ../tree-sitter-shapescript
tree-sitter generate --js-runtime native --abi 14
tree-sitter test
git add -A && git commit -m "Generate ShapeScript parser"
git rev-parse HEAD
```

### 2. Point `extension.toml` at that commit

Paste the commit SHA from `git rev-parse HEAD` into `rev = "..."` in `extension.toml`.

### 3. Install as a Dev Extension in Zed

1. Open Zed.
2. Open the Command Palette (`Cmd+Shift+P`) and run **`zed: install dev extension`**.
3. Select this `zed-shapescript` folder.
4. Open `samples/example.shape` (or any of your `.shape` files).
5. If anything fails to compile, check **`zed: open log`** in the Command Palette.

*(Note: Zed automatically downloads the WASI SDK to compile Tree-sitter grammars. No Rust code is required for a grammar-only extension.)*

## Publishing to Zed's Extension Registry

1. Push `tree-sitter-shapescript` (including generated `src/` files) to GitHub.
2. Update `extension.toml` in `zed-shapescript`:
   - Set `authors`, `repository`, and `[grammars.shapescript].repository` to your GitHub URLs.
   - Set `[grammars.shapescript].rev` to the commit SHA on GitHub.
3. Push `zed-shapescript` to GitHub.
4. Fork [`zed-industries/extensions`](https://github.com/zed-industries/extensions), add `zed-shapescript` as a git submodule under `extensions/shapescript`, add an entry to `extensions.toml`, and open a Pull Request.

### License

Licensed under the [BSD Zero Clause License (0BSD)](LICENSE).

> **Registry note:** Zed's `zed-industries/extensions` CI enforces a license allowlist (`Apache-2.0`, `BSD-2-Clause`, `BSD-3-Clause`, `CC-BY-4.0`, `GPL-3.0`, `LGPL-3.0`, `MIT`, `Unlicense`, `zlib`). If CI rejects `0BSD` when opening your PR, you can either request adding `0BSD` to Zed's allowlist or use `BSD-2-Clause`/`MIT` for `zed-shapescript` while keeping `tree-sitter-shapescript` under `0BSD`.
