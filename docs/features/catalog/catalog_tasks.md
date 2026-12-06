# Catalog · tasks

<!-- Written once by /fledge:plan-feature. Change only when the plan changes. -->

## 1. Mock gate + fixture
Change the mock gate in `dio_client.dart` to `Env.useMockApi && !Env.isProduction` and update the `env.dart` doc. Set `USE_MOCK_API: true` in development and staging json. Add `assets/mock_api/get_products.json` with 30 invented products (overlaps per the plan; one at `priceCents: 1200`).
- Done when: fixture is valid JSON with 30 unique ids P001..P030 and the 5 categories; analyze clean; the existing `mock_api_interceptor_test` still passes.
- Tests: none
- Depends on: none
- Touches: lib/core/network/, lib/core/env/, env/, assets/mock_api/

## 2. Core catalog: model, repository, price format
`Product` (freezed + json), `Category` enum, `CatalogRepository` (`getAll`, `byId`, in-memory cache of successes), price helper from cents. Register in get_it.
- Done when: `fvm dart run build_runner build -d` and analyze clean; unit tests pass.
- Tests: unit: maps the fixture to 30 products; malformed fixture returns Failure; second `getAll()` doesn't re-request; `byId` unknown id returns Failure; price helper formats 1200 as "$12.00".
- Depends on: 1
- Touches: lib/core/catalog/, lib/core/di/, test/core/catalog/

## 3. Catalog list on Home (thinnest end-to-end)
`CatalogCubit` (loading, success, error + retry), `CatalogPage` wired into Home, tiles with icon, name, price and category chip. Loading, empty and error states; l10n strings (en + es). Keys `catalog_list`, `product_tile_<id>`.
- Done when: app on ios shows 30 products offline; error state shows retry; analyze clean; tests pass.
- Tests: unit: loading -> success; repository failure -> error state with retry. widget: list renders products and the error state calls retry.
- Depends on: 2
- Touches: lib/features/catalog/, lib/features/home/, lib/l10n/arb/, test/features/

## 4. Category filter chips
All/Kitchen/Kids/Home/Outdoor/Tech chips above the list, client-side filter in `CatalogCubit`. Keys `category_chip_<name>`.
- Done when: tapping Kitchen shows only Kitchen products; All restores the full list; chips stay usable at 1.5x text and in dark mode.
- Tests: unit: select category filters. widget: selecting the "Kitchen" chip shows only Kitchen products.
- Depends on: 3
- Touches: lib/features/catalog/, test/features/catalog/

## 5. Product detail page
Route `/products/:id`, `ProductDetailCubit` using `byId`, page with name, price, category, description, tags. Tile tap navigates. Loading and error states. Keys `product_detail_page`.
- Done when: tapping a tile opens the detail page with all fields; an unknown id shows the error state; back returns to the list with its filter.
- Tests: widget: detail page shows "$12.00" for priceCents 1200.
- Depends on: 3
- Touches: lib/features/catalog/, lib/core/router/, test/features/catalog/

## 6. Ask ShopMate FAB + placeholder route
Floating button on Home (`open_assistant_fab`) pushing `/assistant`, a placeholder page "coming soon" (l10n) in `lib/features/assistant/view/`.
- Done when: FAB is visible on Home, opens the placeholder, back returns; analyze clean; full `fvm flutter test` passes (update the old home page test).
- Tests: widget: tapping the FAB opens the placeholder route.
- Depends on: 3
- Touches: lib/features/assistant/, lib/features/home/, lib/core/router/, test/features/
