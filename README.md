# Total Commander APFS & HFS+ (WFX)

[Русский](#русский) · [English](#english)

[![Release](https://img.shields.io/github/v/release/chuikoff/APFS_WFX)](https://github.com/chuikoff/APFS_WFX/releases)
[![License: MIT + GPL-2.0-or-later](https://img.shields.io/badge/License-MIT%20%2B%20GPL--2.0--or--later-blue.svg)](LICENSE)
[![Total Commander](https://img.shields.io/badge/Total%20Commander-WFX-green.svg)](https://www.ghisler.com/)
[![Windows](https://img.shields.io/badge/Windows-x86%20%7C%20x64-lightgrey.svg)](#)

Плагин Total Commander (WFX): читает USB-флешки и диски из macOS (APFS и HFS+) прямо в Windows.

---

## Русский

**APFS_WFX** — плагин файловой системы (WFX) для [Total Commander](https://www.ghisler.com/). Он читает физические накопители (USB-флешки, внешние SSD/HDD) с файловыми системами macOS и копирует с них файлы. Поддерживаются:

- **Apple APFS** (macOS High Sierra — Sequoia);
- **HFS+ / Mac OS Extended** (macOS Yosemite — Sequoia).

### Возможности

- Прямой доступ к накопителям: плагин сканирует физические диски Windows `\\.\PhysicalDriveX`, находит GPT- и MBR-разделы с APFS (`7C3457EF-0000-11AA-AA11-00306543ECAC`) и HFS+ (`48465300-0000-11AA-AA11-00306543ECAC`), а также накопители без разметки.
- Тома APFS и HFS+: каждый том накопителя (*Macintosh HD*, *Data*, *Preboot*, *Recovery*, разделы HFS+) показан как отдельный каталог. Каталоги HFS+ читаются по B-tree.
- Сжатие Apple Decmpfs (LZVN, LZFSE, ZLIB, COPY).
- Эскизы изображений и медиафайлов (Ctrl+Shift+F1) для томов APFS и HFS+.
- Каталоги, файлы, даты создания и изменения, точные размеры.
- F3 открывает файл во Lister, F5 копирует на локальный диск Windows, Enter извлекает файл во временную папку и открывает его.
- Русские и другие юникодные имена файлов из macOS показываются без искажений.
- Окно «О программе» по Alt+Enter на плагине.
- Режим только чтения.

### Требования

- Total Commander **32- или 64-бит** (в архиве `apfs.wfx` и `apfs.wfx64`).
- Windows.
- **Total Commander нужно запускать от имени администратора**: доступ к «сырым» секторам `\\.\PhysicalDriveX` в Windows требует прав администратора.

### Установка

1. Скачайте архив со страницы [Releases](https://github.com/chuikoff/APFS_WFX/releases).
2. Запустите Total Commander от имени администратора и откройте архив (Enter). Он подхватит `pluginst.inf` и предложит установить плагин. Нажмите «Да».
3. После обновления полностью перезапустите Total Commander.

Вручную: *Конфигурация → Настройка → Плагины → Плагины файловой системы (.WFX) → Добавить* — выберите `apfs.wfx64` (64-бит TC) или `apfs.wfx` (32-бит TC) и укажите имя для Сетевого окружения, например `Mac APFS Drives`.

### Использование

1. Подключите USB-флешку или внешний диск Mac (APFS или HFS+).
2. В Total Commander откройте «Сетевое окружение» и войдите в `Mac APFS Drives`.
3. Выберите накопитель, затем том.

| Клавиша | Действие |
| --- | --- |
| F3 | Просмотр файла |
| F5 | Копирование на диск Windows |
| Enter | Открыть файл программой Windows по умолчанию |
| Ctrl+Shift+F1 | Режим эскизов |
| Ctrl+R | Обновить список дисков |
| Alt+Enter на плагине | Окно «О программе» / Свойства |

### Ограничения

- Только чтение: записать на том macOS плагином нельзя.
- Без прав администратора накопители не видны.

### Сборка

Нужны CMake и Visual Studio (MSVC).

```bat
build.bat
```

Скрипт собирает 64-битную (`apfs.wfx64`) и 32-битную (`apfs.wfx`) версии и упаковывает установочный архив `tc_apfs.zip`.

### Лицензия

Свой код (каталоги `src/`, `res/`, `scripts/`, `tests/` и файлы сборки) под MIT, текст в файле [LICENSE](LICENSE).

Готовые `apfs.wfx` и `apfs.wfx64` содержат apfs-fuse и поэтому распространяются на условиях GPL-2.0-or-later. Исходники — этот репозиторий.

Сторонние компоненты перечислены в [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md): apfs-fuse (GPL-2.0-or-later), lzfse (BSD-3-Clause), miniz (MIT), bzip2 (лицензия bzip2).

---

## English

**APFS_WFX** is a Total Commander file system (WFX) plugin. It reads physical drives (USB sticks, external SSD/HDD) formatted with macOS file systems and copies files from them. Supported:

- **Apple APFS** (macOS High Sierra — Sequoia);
- **HFS+ / Mac OS Extended** (macOS Yosemite — Sequoia).

### Features

- Direct drive access: the plugin scans Windows physical drives `\\.\PhysicalDriveX`, finds GPT and MBR partitions with APFS (`7C3457EF-0000-11AA-AA11-00306543ECAC`) and HFS+ (`48465300-0000-11AA-AA11-00306543ECAC`), and drives without a partition table.
- APFS and HFS+ volumes: each volume (*Macintosh HD*, *Data*, *Preboot*, *Recovery*, HFS+ partitions) appears as a separate folder. HFS+ catalogs are read through the B-tree.
- Apple Decmpfs compression (LZVN, LZFSE, ZLIB, COPY).
- Thumbnails of images and media (Ctrl+Shift+F1) for APFS and HFS+ volumes.
- Folders, files, creation and modification dates, exact sizes.
- F3 opens a file in Lister, F5 copies to a local Windows drive, Enter extracts the file to a temporary folder and opens it.
- Russian and other Unicode file names from macOS show up as they are.
- About window on Alt+Enter on the plugin.
- Read-only mode.

### Requirements

- **32- or 64-bit** Total Commander (the archive contains `apfs.wfx` and `apfs.wfx64`).
- Windows.
- **Run Total Commander as Administrator**: Windows requires administrator rights for raw access to `\\.\PhysicalDriveX`.

### Install

1. Download the archive from [Releases](https://github.com/chuikoff/APFS_WFX/releases).
2. Start Total Commander as Administrator and open the archive (Enter). It picks up `pluginst.inf` and offers to install the plugin. Click Yes.
3. After an update, restart Total Commander completely.

Manually: *Configuration → Options → Plugins → File system plugins (.WFX) → Add* — pick `apfs.wfx64` (64-bit TC) or `apfs.wfx` (32-bit TC) and give it a Network Neighborhood name, for example `Mac APFS Drives`.

### Usage

1. Connect a Mac USB stick or external drive (APFS or HFS+).
2. In Total Commander open Network Neighborhood and enter `Mac APFS Drives`.
3. Pick a drive, then a volume.

| Key | Action |
| --- | --- |
| F3 | View a file |
| F5 | Copy to a Windows drive |
| Enter | Open with the default Windows program |
| Ctrl+Shift+F1 | Thumbnail mode |
| Ctrl+R | Refresh the drive list |
| Alt+Enter on the plugin | About / Properties |

### Limitations

- Read-only: the plugin cannot write to a macOS volume.
- Without administrator rights the drives are not visible.

### Build

CMake and Visual Studio (MSVC) are required.

```bat
build.bat
```

The script builds the 64-bit (`apfs.wfx64`) and 32-bit (`apfs.wfx`) plugins and packs the install archive `tc_apfs.zip`.

### License

The original code (`src/`, `res/`, `scripts/`, `tests/` and the build files) is under MIT, see [LICENSE](LICENSE).

The compiled `apfs.wfx` and `apfs.wfx64` plugins include apfs-fuse and are therefore distributed under GPL-2.0-or-later. The source is this repository.

Third-party components are listed in [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md): apfs-fuse (GPL-2.0-or-later), lzfse (BSD-3-Clause), miniz (MIT), bzip2 (the bzip2 license).

---

## Support / Поддержка

Если модуль помог — можно поддержать автора на Boosty.  
If this module helped you, you can support the author on Boosty:

**[Поддержать на Boosty / Support on Boosty](https://boosty.to/chuikoff)**
