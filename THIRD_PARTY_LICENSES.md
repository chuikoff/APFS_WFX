# Сторонние компоненты / Third-party components

В плагин `apfs.wfx` / `apfs.wfx64` статически вкомпилированы перечисленные ниже библиотеки. Их лицензии действуют вместе с условиями на готовый плагин (GPL-2.0-or-later, см. пояснение в [LICENSE](LICENSE)).

The libraries below are statically linked into `apfs.wfx` / `apfs.wfx64`. Their licenses apply together with the terms for the compiled plugin (GPL-2.0-or-later, see the note in [LICENSE](LICENSE)).

## apfs-fuse

- Автор: Simon Gander, © 2017
- Каталог: `apfs-fuse-src/`
- Лицензия: GPL-2.0-or-later
- Текст: `apfs-fuse-src/LICENSE` (в архиве плагина — `LICENSE-GPL-2.0.txt`)

В `apfs-fuse-src/LICENSE` лежит текст GPL версии 2. В заголовках файлов ApfsLib написано «version 2 of the License, or (at your option) any later version», поэтому лицензия — GPL-2.0-or-later, а не «только версии 2».

У части файлов шапки с лицензией нет: несколько единиц в `apfs-fuse-src/ApfsLib/` (`CheckPointMap`, `DeviceVDI`, `DiskImageFile`, `GptPartitionMap`, `KeyMgmt`, `PList`, `Unicode`) и весь каталог `apfs-fuse-src/Crypto/`. Откуда они взяты, в файлах не сказано. Ниже считается, что на них распространяется лицензия проекта apfs-fuse. Это допущение, не установленный факт.

Каталоги `apfsfuse`, `ApfsDump`, `ApfsDumpQuick` и `ApfsUtil` в плагин не входят, но тоже лежат в `apfs-fuse-src/` под той же лицензией.

## lzfse / lzvn

- Автор: Apple Inc., © 2015–2016
- Каталог: `apfs-fuse-src/3rdparty/lzfse/` (исходный репозиторий: https://github.com/lzfse/lzfse)
- Лицензия: BSD-3-Clause
- Текст: `apfs-fuse-src/3rdparty/lzfse/LICENSE` (в архиве плагина — `LICENSE-lzfse.txt`)

## miniz 11.3.2

- Авторы: RAD Game Tools, Valve Software, Rich Geldreich and Tenacious Software LLC
- Каталог: `miniz-src/`
- Лицензия: MIT
- Текст: `miniz-src/LICENSE` (в архиве плагина — `LICENSE-miniz.txt`)

В плагине miniz заменяет zlib, который в оригинальном apfs-fuse использовался отдельно.

## bzip2

- Автор: Julian Seward, © 1996–2010
- Каталог: `bzip2-src/`
- Лицензия: лицензия bzip2 (условия близки к BSD)
- Текст: `bzip2-src/COPYING` (в архиве плагина — `LICENSE-bzip2.txt`)
