# Catalog: browse, filter, detail, Ask ShopMate

Recorded by fledge `demo.dart` from real Marionette CLI results on 2026-12-06T18:21 (16s).

| # | Step | Command | Result |
|---|---|---|---|
| 01 | Home lists the 30 bundled products | `set-device-config --reset --platform-brightness light` | ✓ Device config updated |
| 01 | Home lists the 30 bundled products | `take-screenshots` | ✓ shots/01-home-lists-the-30-bundled-products.png |
| 02 | Kitchen chip filters the list | `tap --key category_chip_kitchen` | ✓ Tapped element matching: {key: category_chip_kitchen} |
| 02 | Kitchen chip filters the list | `take-screenshots` | ✓ shots/02-kitchen-chip-filters-the-list.png |
| 03 | Tapping a product opens its details | `tap --key product_tile_P001` | ✓ Tapped element matching: {key: product_tile_P001} |
| 03 | Tapping a product opens its details | `take-screenshots` | ✓ shots/03-tapping-a-product-opens-its-details.png |
| 04 | Back returns to the filtered list | `press-back-button` | ✓ Back button pressed, route was popped |
| 04 | Back returns to the filtered list | `take-screenshots` | ✓ shots/04-back-returns-to-the-filtered-list.png |
| 05 | Ask ShopMate opens the placeholder | `tap --key open_assistant_fab` | ✓ Tapped element matching: {key: open_assistant_fab} |
| 05 | Ask ShopMate opens the placeholder | `take-screenshots` | ✓ shots/05-ask-shopmate-opens-the-placeholder.png |
| 06 | All chip restores the full list (dark mode) | `press-back-button` | ✓ Back button pressed, route was popped |
| 06 | All chip restores the full list (dark mode) | `tap --key category_chip_all` | ✓ Tapped element matching: {key: category_chip_all} |
| 06 | All chip restores the full list (dark mode) | `set-device-config --platform-brightness dark` | ✓ Device config updated |
| 06 | All chip restores the full list (dark mode) | `take-screenshots` | ✓ shots/06-all-chip-restores-the-full-list-dark-mod.png |
| 07 | Large text (1.5x) stays usable | `set-device-config --platform-brightness light --text-scale 1.5` | ✓ Device config updated |
| 07 | Large text (1.5x) stays usable | `take-screenshots` | ✓ shots/07-large-text-1-5x-stays-usable.png |
| 08 | Reset | `set-device-config --reset` | ✓ Device config reset to platform defaults |

App logs: no exceptions or overflow errors.
