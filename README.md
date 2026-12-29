# LakoMacros

Two action bar buttons for **World of Warcraft Forever**. LakoMacros checks your bags and updates two character macros as your supplies change. It works on its own and has no addon dependencies.

[Download the latest release](https://github.com/Surlako/LakoMacros/releases/latest) · [Report an issue](https://github.com/Surlako/LakoMacros/issues)

| Macro | Normal press | Hold Alt and press |
| --- | --- | --- |
| **LakoHealth** | Use a Healthstone first. Once you have no stones left, use your strongest healing potion. | Use the best bandage you can apply on your living friendly target. With no target, a dead target or a hostile target, bandage yourself. |
| **LakoFood** | Use your best mana drink. | Eat your best plain health food. Buff food is excluded. |

## Get started

1. Download the `-forever.zip` asset from [Releases](https://github.com/Surlako/LakoMacros/releases). Extract it into your Forever client's `Interface/AddOns` folder. Check that `Interface/AddOns/LakoMacros/LakoMacros.toc` exists and restart the game.
2. On the character you want to use, leave combat, close the macro editor and type **`/lkm`**. Keep two character macro slots free.
3. Open **`/macro`** and drag **LakoHealth** and **LakoFood** from the character-specific tab onto your bars. Leave Alt plus the same keys unbound so the modifier reaches the macros.

Repeat steps 2 and 3 for each character you want to enable. For WowUp, select the Forever client and use **Install from URL** with `https://github.com/Surlako/LakoMacros`.

## How item selection works

- The addon reads your backpack and equipped bags. Bank items are ignored. It ranks supported supplies by total restoration, using average healing for potions. Equal-strength conjured or perishable items go first.
- It checks character level and First Aid skill. Plain items that restore both mana and health can qualify for both sides of LakoFood. The [item list](LakoMacros/Items.lua) deliberately excludes unknown foods and buff foods. If a button has no matching item, that press does nothing.
- Each press attempts one item. If you have one Healthstone and a stack of Major Healing Potions, the first successful normal press uses the stone. The next normal press attempts a potion, even during the same fight. Alt bandaging leaves that order alone.
- WoW locks macro changes during combat. LakoHealth prepares a sequence before combat, up to the macro length limit. A failed use, cooldown or missing item cannot be skipped automatically. Using a supply from a different button can leave the sequence out of date until combat ends. A new scan runs after combat and after the macro editor closes.
- A living friendly target stays selected even if it is too far away to bandage. Clear your target to bandage yourself. The addon never cancels shapeshift forms.

## Controls

| Command | Effect |
| --- | --- |
| `/lkm` | Enable or refresh on this character and show the selected supplies. |
| `/lkm status` | Show the current choices if enabled. |
| `/lkm off` | Pause automatic updates and leave both macros in place. |
| `/lkm restore` | Recreate missing macros and resume updates. |

If a macro already uses one of these names, LakoMacros leaves it alone. Manual changes to a managed macro also stop updates for that macro. To start over, rename the edited macro, close the editor and use `/lkm restore`. The addon never deletes macros or changes key bindings.

## Development

Run `lua5.1 tests/check.lua` from the repository root to check item selection, macro generation and macro ownership. Run `python3 scripts/package.py` to build the installable ZIP in `dist/`. The automated checks use simulated WoW APIs.
