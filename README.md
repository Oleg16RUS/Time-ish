# Time-ish

**The Inaccurate Time Service** · XTeink X4 Pro  XTeink X4 Classic · v1.0.3 · Oleg16RUS

[Русская версия](README.ru.md) · [Download from GitHub Releases](https://github.com/Oleg16RUS/Time-ish/releases/latest)

A sloth runs the clock on your e-reader’s lock screen. At half past eight, the verdict is *Caffeine required*. By quarter past one, the time is official but the clerk is *Still chewing*.

| 08:30 | 10:45 | 13:15 | 16:30 |
| :---: | :---: | :---: | :---: |
| ![08:30](docs/screenshots/en-0830.png) | ![10:45](docs/screenshots/en-1045.png) | ![13:15](docs/screenshots/en-1315.png) | ![16:30](docs/screenshots/en-1630.png) |

## A day at the time service

The clock spells out your device’s local time. The sloth changes shifts every three hours, and a fresh caption appears every half hour. From midnight to 6 a.m. the office is closed. The clock keeps working.

| 19:10 | 22:15 | 01:05 | 03:45 |
| :---: | :---: | :---: | :---: |
| ![19:10](docs/screenshots/en-1910.png) | ![22:15](docs/screenshots/en-2215.png) | ![01:05](docs/screenshots/en-0105.png) | ![03:45](docs/screenshots/en-0345.png) |

The app includes eight illustrations and 61 captions per language. It works offline and needs no additional image files. All screenshots here come from InkEmu running version 1.0.3 at 480 × 800 pixels. Click an image for the original PNG.

## Install and set up

1. Open the [latest release](https://github.com/Oleg16RUS/Time-ish/releases/latest) and download the `.xtapp` file under **Assets**. Copy it to the root of your microSD card. Open it in **All Files** and confirm installation.
2. Launch **Time-ish**. The first launch defaults to Russian. Tap the third row, **Язык**, then **English**.
3. Choose **Clock updates** and select 1, 5 or 10 minutes. Changes are saved automatically.
4. Tap **Lock screen** → **Set as lock screen** and confirm if prompted. Exit and lock the reader to see the clock.

| Settings | Clock updates | Language |
| :---: | :---: | :---: |
| ![Settings](docs/screenshots/en-settings.png) | ![Clock updates](docs/screenshots/en-interval.png) | ![Language](docs/screenshots/en-languages.png) |

To turn it off, open **Lock screen** → **Disable lock screen**. If the time is wrong, check the reader’s clock and time zone.

## Eight languages

English, Russian, German, Spanish, Brazilian Portuguese, Simplified Chinese, French and Italian each have their own time expressions. Compare German *halb fünf* with Spanish *las diez menos cuarto*.

| Deutsch | Español | Português (Brasil) |
| :---: | :---: | :---: |
| ![Deutsch](docs/screenshots/de-1630.png) | ![Español](docs/screenshots/es-0945.png) | ![Português (Brasil)](docs/screenshots/pt-br-0755.png) |

| 简体中文 | Français | Italiano |
| :---: | :---: | :---: |
| ![简体中文](docs/screenshots/zh-cn-1420.png) | ![Français](docs/screenshots/fr-1645.png) | ![Italiano](docs/screenshots/it-2230.png) |

## What changed in 1.0.3

The office sign used to say *The Accurate Time Service*. Someone found a marker and squeezed **IN** above the line. The sloth has made the same correction in all eight languages.

## How the clock speaks

In Russian, 4:36 can be read as either “thirty-six minutes past four” or “twenty-four minutes to five.” Lock the reader again within the same minute and you’ll see the same phrasing.

## Build and test

Target firmware **261220**, API **2.33**. This release was tested in InkEmu 0.3.0. Physical device verification is pending.

Run from the repository root with Python 3 and the Lua 5.4 shared library installed.

```sh
python -m pip install Pillow cryptography inkemu==0.3.0
python build.py
python tests/check.py
python tests/device.py
python tests/gallery.py
```

The build writes the installer to the repository root. The gallery script refreshes the screenshots. Edit [time expressions](src/clock.lua), [captions](src/lines.txt) or [headings](src/labels.lua) in the source files. The generated Lua files in `app/` are overwritten on build.

The bundled glyph outlines are derived from Merriweather and Noto Sans CJK under the SIL Open Font License. See [Merriweather](art/OFL.txt) and [Noto](art/Noto-LICENSE.txt).
