# Steward Badges for Daylight

Daylight bag and bank badges are included in **Bag Steward 0.7.0 and later**. Install Bag Steward for new setups. If you already use both addons, update them in either order. Once Bag Steward is current, you can remove this companion and keep your existing badge preferences and item decisions. [Get Bag Steward](https://www.curseforge.com/wow/addons/bag-steward)

See what to do with each stack in your current character's Daylight bags and bank. The letter comes from the same plan that Bag Steward and Mail Steward use.

![Item advice badges in Daylight bags](https://media.forgecdn.net/attachments/2352/760/daylight-stack-advice-png.png)

- **K** — Keep on this character.
- **V** — Vendor.
- **A** — Auction, after the shared configurable auction threshold.
- **B** — Keep in the bank or with a bank alt.
- **M** — Mail to an alt. Bag Steward shows the recipient and why they need the item.
- **D** — Disenchant on this character when expected materials clear the shared gain threshold.
- **X** — A leftover from a completed quest. Once all known uses are finished, sell it if a vendor will pay for it or discard it when you need room.

The badge shares Bag Steward’s selected evaluator and manual choices, so it does not introduce a competing score. Independent gear-upgrade arrows and other bag-corner indicators are preserved.

When Daylight also accepts Bag Steward's Baganator corner widget, this companion keeps a single route badge on Daylight slots. Baganator badges remain enabled for characters using Baganator.

## Setup with older Bag Steward versions

For WoW Forever. Requires DaylightUI’s Bags module, ItemTree, and Bag Steward. Configure the evaluator and item decisions in Bag Steward. This companion only displays advice; it does not sell, delete or send items.

[Bag Steward](https://www.curseforge.com/wow/addons/bag-steward) · [DaylightUI](https://www.curseforge.com/wow/addons/daylightui) · [ItemTree](https://www.curseforge.com/wow/addons/itemtree)

[Source code](https://github.com/bhuddleston42/StewardBadges) · [Report an issue](https://github.com/bhuddleston42/StewardBadges/issues)

## Publishing

Push a stable annotated version tag matching the TOC, such as `v1.2.0`, to publish. GitHub Actions validates the source and packages a GitHub release; the connected CurseForge native packager handles the CurseForge Release file through its push webhook. No CurseForge publishing token belongs in this repository or its Actions secrets.

## Feedback

[Report an issue](https://github.com/bhuddleston42/StewardBadges/issues) with the addon version, expected behavior and Lua error if available.

## Testing

Release packaging and Lua syntax are checked automatically. Included regression tests use simulated game APIs. Real gameplay and combinations of third-party addons can expose additional issues; please report them.
