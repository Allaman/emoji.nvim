# Changelog

## [8.0.0](https://github.com/Allaman/emoji.nvim/compare/v7.1.1...v8.0.0) (2026-12-14)


### ⚠ BREAKING CHANGES

* Require at least Neovim >= 0.11

### Features

* Require at least Neovim &gt;= 0.11 ([d2db18b](https://github.com/Allaman/emoji.nvim/commit/d2db18bd88b2acc15918ff30e7ae02eccc1033a4))

## [7.1.1](https://github.com/Allaman/emoji.nvim/compare/v7.1.0...v7.1.1) (2026-12-12)


### Bug Fixes

* Use new vim.validate format ([6b61f4c](https://github.com/Allaman/emoji.nvim/commit/6b61f4c48faf2999929147a6dabbe49f49269436))

## [7.1.0](https://github.com/Allaman/emoji.nvim/compare/v7.0.0...v7.1.0) (2026-12-06)


### Features

* Add a plugin disable toggle ([a42495f](https://github.com/Allaman/emoji.nvim/commit/a42495ffd56ded4be4c67ba87a391b80ca94a1dc))

## [7.0.0](https://github.com/Allaman/emoji.nvim/compare/v6.3.0...v7.0.0) (2026-12-06)


### ⚠ BREAKING CHANGES

* Requires Neovim >=0.10

### Features

* Add &lt;plug&gt; mappings ([105822f](https://github.com/Allaman/emoji.nvim/commit/105822feaa41f482da8d5052ed59bc9583309665))
* Add healtcheck ([65a4f41](https://github.com/Allaman/emoji.nvim/commit/65a4f41a5552d665d5fe27da02dc0a42f0db889a))
* Add options validation ([af478c6](https://github.com/Allaman/emoji.nvim/commit/af478c66ba5f421e5b4fc7269bbfc6c728f55e28))
* Auto-detect plugin installation directory ([0045783](https://github.com/Allaman/emoji.nvim/commit/00457831ef53a631f5125ff3f2b8b9932020c994))
* Requires Neovim &gt;=0.10 ([8cd6c87](https://github.com/Allaman/emoji.nvim/commit/8cd6c878d7bd3901bbd215627e44f8e4be71c016))


### Bug Fixes

* continue typing after inserted emoji ([a670274](https://github.com/Allaman/emoji.nvim/commit/a670274964d8dc08bbfcfe56a1bc9a2b79eac410))
* lazy loading when actually needed ([dc29c1b](https://github.com/Allaman/emoji.nvim/commit/dc29c1bb88478cf78b4b991987550d9fed85ff02))

## [6.3.0](https://github.com/Allaman/emoji.nvim/compare/v6.2.0...v6.3.0) (2026-11-22)


### Features

* add optional search keywords to kaomoji data ([5bbd31e](https://github.com/Allaman/emoji.nvim/commit/5bbd31eef8689a2f27ea75fe3ce147911f65509c)), closes [#61](https://github.com/Allaman/emoji.nvim/issues/61)

## [6.2.0](https://github.com/Allaman/emoji.nvim/compare/v6.1.0...v6.2.0) (2026-09-20)


### Features

* Update to Emoji Version 18 ([38be4f6](https://github.com/Allaman/emoji.nvim/commit/38be4f62179d58e90ac7abc11b8a59b052da8eb0))

## [6.1.0](https://github.com/Allaman/emoji.nvim/compare/v6.0.4...v6.1.0) (2026-06-18)


### Features

* add new Telescope extensions kaomoji to support kaomoji picker ([6d4aab8](https://github.com/Allaman/emoji.nvim/commit/6d4aab8b127946bcce79de351f17d9d4f2dd1684))

## [6.0.4](https://github.com/Allaman/emoji.nvim/compare/v6.0.3...v6.0.4) (2026-04-17)


### Bug Fixes

* Remove table.unpack call [#54](https://github.com/Allaman/emoji.nvim/issues/54) ([247aa96](https://github.com/Allaman/emoji.nvim/commit/247aa96c03b343987ed0782c6e00201d781746e3))

## [6.0.3](https://github.com/Allaman/emoji.nvim/compare/v6.0.2...v6.0.3) (2026-04-13)


### Bug Fixes

* Update various APIs ([07a378c](https://github.com/Allaman/emoji.nvim/commit/07a378c490d9f1beb4808cfe7a0cfab8165b8f3c))

## [6.0.2](https://github.com/Allaman/emoji.nvim/compare/v6.0.1...v6.0.2) (2026-04-02)


### Bug Fixes

* Search by unicode name ([#50](https://github.com/Allaman/emoji.nvim/issues/50)) ([edbcb06](https://github.com/Allaman/emoji.nvim/commit/edbcb068c082b961841bbf23c4f01b5b665cb7ef))

## [6.0.1](https://github.com/Allaman/emoji.nvim/compare/v6.0.0...v6.0.1) (2026-03-22)


### Bug Fixes

* make Neovim version check more robust ([d9fe502](https://github.com/Allaman/emoji.nvim/commit/d9fe502d488a62c1c022e89f1402b7ec721d245c))

## [6.0.0](https://github.com/Allaman/emoji.nvim/compare/v5.0.2...v6.0.0) (2026-01-11)


### ⚠ BREAKING CHANGES

* Update to Emoji Version 17

### Features

* Update to Emoji Version 17 ([e477ef9](https://github.com/Allaman/emoji.nvim/commit/e477ef90b737579374b1ea1d5ca8284528a69949))


### Bug Fixes

* Remove redundant emojis.json ([57a2646](https://github.com/Allaman/emoji.nvim/commit/57a2646f884532292a8eb60543d81b305eaae57a))

## [5.0.2](https://github.com/Allaman/emoji.nvim/compare/v5.0.1...v5.0.2) (2026-01-04)


### Bug Fixes

* **cmp:** Revert "correct type annotation and field name typo" ([bd91fbc](https://github.com/Allaman/emoji.nvim/commit/bd91fbc382c7f8b9ea535d79a0b87f26b398709b))

## [5.0.1](https://github.com/Allaman/emoji.nvim/compare/v5.0.0...v5.0.1) (2025-12-12)


### Bug Fixes

* **cmp:** correct type annotation and field name typo ([3f05b27](https://github.com/Allaman/emoji.nvim/commit/3f05b275eefa479aa50a4b5deec8d66df90505f3))
* improve JSON decode error handling and tests ([688fd57](https://github.com/Allaman/emoji.nvim/commit/688fd571417419e29d1b268270aac0577196f5b8))
* replace deprecated vim.api.nvim_notify with vim.notify ([002399b](https://github.com/Allaman/emoji.nvim/commit/002399b619568af909c32986035e7bd8c2b63167))

## [5.0.0](https://github.com/Allaman/emoji.nvim/compare/v4.0.0...v5.0.0) (2025-03-23)


### ⚠ BREAKING CHANGES

* Remove automatic emoji data update

### Continuous Integration

* Remove automatic emoji data update ([4da4d8a](https://github.com/Allaman/emoji.nvim/commit/4da4d8ad12ac2f32804e356699784350bdb766f9))

## [4.0.0](https://github.com/Allaman/emoji.nvim/compare/v3.2.0...v4.0.0) (2024-12-17)


### ⚠ BREAKING CHANGES

* Don't pollute command namespace for each action

### Features

* Don't pollute command namespace for each action ([d545414](https://github.com/Allaman/emoji.nvim/commit/d545414ef7221798b598c6c270dc33d488897bb3))

## [3.2.0](https://github.com/Allaman/emoji.nvim/compare/v3.1.0...v3.2.0) (2024-11-10)


### Features

* update emojis ([#32](https://github.com/Allaman/emoji.nvim/issues/32)) ([9ba0f30](https://github.com/Allaman/emoji.nvim/commit/9ba0f30829ce942001c7afa039e96718aef8f783))

## [3.1.0](https://github.com/Allaman/emoji.nvim/compare/v3.0.0...v3.1.0) (2024-11-03)


### Features

* Make path handling more robust [#29](https://github.com/Allaman/emoji.nvim/issues/29) ([#30](https://github.com/Allaman/emoji.nvim/issues/30)) ([918b1df](https://github.com/Allaman/emoji.nvim/commit/918b1df33f8dbca94e3e1064d993f7b8b2d437af))

## [3.0.0](https://github.com/Allaman/emoji.nvim/compare/v2.1.1...v3.0.0) (2024-11-01)


### ⚠ BREAKING CHANGES

* Rename user commands and replace emoji.vim with emoji.lua #26 ([#27](https://github.com/Allaman/emoji.nvim/issues/27))

### Features

* Rename user commands and replace emoji.vim with emoji.lua [#26](https://github.com/Allaman/emoji.nvim/issues/26) ([#27](https://github.com/Allaman/emoji.nvim/issues/27)) ([db76227](https://github.com/Allaman/emoji.nvim/commit/db762271d4c3ad01a83c6296a4da2c5becd262da))

## [2.1.1](https://github.com/Allaman/emoji.nvim/compare/v2.1.0...v2.1.1) (2024-10-20)


### Bug Fixes

* Differentation of emojis and kaomojis ([93ea09d](https://github.com/Allaman/emoji.nvim/commit/93ea09d493aba1b4e3cbd6a4dbe69349399c7db2))

## [2.1.0](https://github.com/Allaman/emoji.nvim/compare/v2.0.0...v2.1.0) (2024-10-14)


### Features

* update emojis ([#22](https://github.com/Allaman/emoji.nvim/issues/22)) ([b7267ae](https://github.com/Allaman/emoji.nvim/commit/b7267aec95c95fdfeb71e1f2133623bc590df6ef))

## [2.0.0](https://github.com/Allaman/emoji.nvim/compare/v1.2.0...v2.0.0) (2024-10-06)


### ⚠ BREAKING CHANGES

* Use emojis-app.com instead of emojisource.app

### Features

* Use emojis-app.com instead of emojisource.app ([959ba47](https://github.com/Allaman/emoji.nvim/commit/959ba4733f7d5f23803727559c444cc91767dc1c))

## [1.2.0](https://github.com/Allaman/emoji.nvim/compare/v1.1.0...v1.2.0) (2024-03-10)


### Features

* update emojis ([1e25ecc](https://github.com/Allaman/emoji.nvim/commit/1e25eccb6a46cd65dec7051c9db7356fe2234b40))

## [1.1.0](https://github.com/Allaman/emoji.nvim/compare/v1.0.3...v1.1.0) (2024-03-07)


### Features

* Add kaomoji support [#6](https://github.com/Allaman/emoji.nvim/issues/6) ([d4535fe](https://github.com/Allaman/emoji.nvim/commit/d4535fe0bad708e606bb01cae50c05f7f2f69431))

## [1.0.3](https://github.com/Allaman/emoji.nvim/compare/v1.0.2...v1.0.3) (2024-02-26)


### Bug Fixes

* do not overwrite all cmp sources [#5](https://github.com/Allaman/emoji.nvim/issues/5) ([9f4d3a4](https://github.com/Allaman/emoji.nvim/commit/9f4d3a418ae1478d2eee6e200d6a390c72256c9e))

## [1.0.2](https://github.com/Allaman/emoji.nvim/compare/v1.0.1...v1.0.2) (2024-02-26)


### Bug Fixes

* autocompletion not triggering after quote character ([da3fa2c](https://github.com/Allaman/emoji.nvim/commit/da3fa2c4b9521aabd8b01d2d7547839a3ac8f42e))

## [1.0.1](https://github.com/Allaman/emoji.nvim/compare/v1.0.0...v1.0.1) (2024-02-24)


### Bug Fixes

* remove obsolet json files from developing ([ef178bf](https://github.com/Allaman/emoji.nvim/commit/ef178bf8ca03260619aa6dc750a6525e58f82aed))

## 1.0.0 (2024-02-23)


### Bug Fixes

* exposed functions in init.lua ([828ad91](https://github.com/Allaman/emoji.nvim/commit/828ad9120312d5bcbdf934dc11d8a82d8d79ab97))
