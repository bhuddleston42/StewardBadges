# Steward Badges for Daylight

One compact badge on each Daylight bag stack, using the same item decision as Bag Steward and Mail Steward.

![Item advice badges in Daylight bags](https://media.forgecdn.net/attachments/2352/760/daylight-stack-advice-png.png)

- **K** — Keep on this character.
- **V** — Vendor.
- **A** — Auction, after the shared configurable auction threshold.
- **B** — Keep in the bank or with a bank alt.
- **Envelope** — Send a bag upgrade to a named alt. Bag Steward shows the recipient and slot gain in its Send to alt filter.
- **D** — Disenchant on this character when expected materials clear the shared gain threshold.
- **X** — Obsolete quest item: all known quest uses are completed and no remaining use is known. Bag Steward recommends Vendor when valuable, otherwise Discard / Make room. Caveated leftovers keep their ordinary badges.

The badge shares Bag Steward’s selected evaluator and manual choices, so it does not introduce a competing score. Independent gear-upgrade arrows and other bag-corner indicators are preserved.

When Daylight also accepts Bag Steward's Baganator corner widget, this companion keeps a single route badge on Daylight slots. Baganator badges remain enabled for characters using Baganator.

## Requirements and setup

For WoW Forever. Requires DaylightUI’s Bags module, ItemTree, and Bag Steward. Configure the evaluator and item decisions in Bag Steward. This companion only displays advice; it does not sell, delete or send items.

[Bag Steward](https://www.curseforge.com/wow/addons/bag-steward) · [DaylightUI](https://www.curseforge.com/wow/addons/daylightui) · [ItemTree](https://www.curseforge.com/wow/addons/itemtree)

[Source code](https://github.com/bhuddleston42/StewardBadges) · [Report an issue](https://github.com/bhuddleston42/StewardBadges/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.2.0`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/StewardBadges/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.
