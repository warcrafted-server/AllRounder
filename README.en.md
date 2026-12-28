# AllRounder

Your character's guide for WoW Forever, in one window: what to do now, what to train and what to skip in your class, dungeons boss by boss, and every mount and pet.

An addon made only for **WoW Forever**. Author: WarCrafted. [Versión en español](README.md) · [Illustrated guide](https://campfire.techmarc.es/allrounder)

## What it does

- **Now:** up to five things worth doing right away (quests in your zone, your trainer, class quests, dungeons, camp, library) and everything else below.
- **Class:** the guide for your specialization with its rotation, talents and stats; which spells to train and which to skip, with prices; class quests and a gold plan.
- **Dungeons:** the bosses with how to fight them, their abilities and the loot that suits you; dangerous enemies and every quest.
- **Collection:** every mount and pet and how to get them, and the 40 library books.
- **On screen:** threat, missing buffs, free bag slots, sleeping bag countdown and a glow on what you can pick up nearby.

![What to do now](docs/img/capturas/AllRounder-0.68.0-ahora-en.webp)

![What to train and what to skip](docs/img/capturas/AllRounder-0.68.0-instructor-en.webp)

![How to fight each boss](docs/img/capturas/AllRounder-0.68.0-jefe-en.webp)

![The loot that suits you](docs/img/capturas/AllRounder-0.68.0-botin-en.webp)

![Mounts and how to get them](docs/img/capturas/AllRounder-0.68.0-monturas-en.webp)

## Installation

Install it from CurseForge, or copy the `AllRounder` folder from the latest [release](https://github.com/warcrafted-server/AllRounder/releases) into `World of Warcraft/_forever_/Interface/AddOns/`. It does not need any other addon.

## Usage

1. Click its minimap icon to open the window.
2. Choose a tab on the right and click a row to see the details.
3. The buttons at the bottom mark the place on the game map.

Options are in Esc → Options → AddOns → AllRounder: choose the on-screen elements there and drag them where you like with Place the elements. In English and Spanish.

## Explorer's Diary

What you discover as you play is noted down on its own and earns you medals and a rank. Open it with the last tab of the window. If you like, you share it from your browser and seal your medals on the [website](https://campfire.techmarc.es/ranking). It is kept on your computer, in the addon's settings:

- Vendors and trainers, with what they sell or teach and its price; where herbs, veins, chests and the objects you open are; who gives and takes each quest and where it is done; and what loot each enemy carries.
- A random number, so that your data is not counted twice.

It never notes down your account, realm, guild, chat or anything about other players. Nothing leaves your computer until you copy the link and press "Send" on the website, where you first see the data and choose whether your character's name appears. People in your guild and group who have the diary receive your rank and the website's latest summary, through the game's hidden messages.

Turn it off in the options, "Note down what I discover". It applies to every Campfire addon that has the diary: they share what is noted and only one of them works.

## Development

Needs Python 3.10 or later with `lupa` (`pip install lupa`). Tests: `python tests/run.py` and `luacheck .`. Package: `python tools/empaquetar.py`.

## Changes

See the [CHANGELOG](CHANGELOG.md).

## Credits and license

**AllRounder** is developed and maintained by **WarCrafted**, its creator and only maintainer.
Copyright (C) 2026 WarCrafted.

[GPL-3.0-or-later](LICENSE) license: you may use, study, modify and share it, also commercially, as long as copies and modified versions are distributed under the same license, with their source code and keeping the copyright notices. It comes with no warranty.

Copies must keep the copyright and license notices. Original repository: https://github.com/warcrafted-server/AllRounder.

World of Warcraft game data (c) Blizzard Entertainment; this project is not affiliated.

### Third-party material

| Component | Author | License | Link |
| --- | --- | --- | --- |
| Quest, objective, NPC, vendor, loot and service data (QuestieDB 1.1.6), in `Data/Generated/` and `Learn/Data/` | Questie team and contributors | GPL-3.0 (see its `LICENSE.md`) | https://github.com/Questie/Questie |

The Questie name and logo are not part of this project.
