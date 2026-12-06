# Catalog · plan

> A shopper can browse a bundled 30-product catalog on Home, filter it by category, and open a product's details, fully offline.

Source: SHOP-1 Product catalog
Run on: ios, web

## Acceptance criteria
- Home shows a list of 30 products: category icon (no network images), name, price in AUD like "$12.00", category chip.
- Filter chips by category: All, Kitchen, Kids, Home, Outdoor, Tech.
- Tapping a product opens a detail page: name, price, category, description, tags.
- Works with no internet (data is bundled in the app).
- A floating "Ask ShopMate" button on home. For now it opens a placeholder route; the assistant arrives in SHOP-2.

## Scope
- In: catalog list + category filter, detail page, mock-served `GET /products`, assistant FAB + placeholder route.
- Out (not now): the assistant itself (SHOP-2), search, real API, product images, cart.

## Decisions
- Shared catalog code in `lib/core/catalog/` (`Product`, `Category`, `CatalogRepository`): SHOP-2 reads it too and features can't import each other.
- Mock gate becomes `Env.useMockApi && !Env.isProduction` (`dio_client.dart`, doc in `env.dart`): staging must honor USE_MOCK_API; production can never mock. Set `USE_MOCK_API: true` in development and staging json.
- Fixture `assets/mock_api/get_products.json`, body is a bare array: simplest; the real API would replace it.
- Fixture: 30 invented products P001..P030; overlaps on purpose: 3 lunchboxes, 3 kettles, 2 backpacks.
- `Product`: freezed + json (`id`, `name`, `category`, `priceCents` int, `description`, `tags`). `Category` enum, unknown category value = parse failure.
- Repository: `Future<Result<List<Product>>> getAll()`, `Future<Result<Product>> byId(id)`. List cached in memory after first success only (failures are not cached). `byId` loads the list if empty; unknown id = Failure.
- Price: formatted from `priceCents` only, via intl `NumberFormat.currency(locale: 'en_AU', symbol: r'$')` helper in `lib/core/catalog/`.
- Category icon: Material icon per `Category` (no network images).
- Filter is client-side in `CatalogCubit` (holds full list + selected category). Loading, empty, error (`ErrorView` + retry), success.
- Detail: route `/products/:id`; `ProductDetailCubit` calls `byId(id)`, so deep links and cold starts work and an unknown id shows the error state.
- FAB: `/assistant` route, placeholder page in `lib/features/assistant/view/` that SHOP-2 replaces; Home navigates by path string.
- Keys: `catalog_list`, `product_tile_<id>`, `category_chip_<all|kitchen|kids|home|outdoor|tech>`, `product_detail_page`, `open_assistant_fab`.
- Strings via l10n (en + es).

## Code map
- Touches: `lib/core/catalog/` (new), `lib/features/catalog/` (new), `lib/features/assistant/view/` (placeholder), `lib/features/home/view/home_page.dart`, `lib/core/network/dio_client.dart`, `lib/core/env/env.dart`, `lib/core/di/injection.dart`, `lib/core/router/app_router.dart`, `lib/l10n/arb/app_{en,es}.arb`, `env/{development,staging}.json`, `assets/mock_api/`.
- Copy patterns from: `lib/core/state/safe_run.dart` (cubit + SafeRun), `lib/core/network/api_guard.dart` (`guard`), `test/core/**`, `test/helpers/pump_app.dart`. No feature to copy from yet.
- Reuse: `core/widgets/error_view.dart`, `empty_view.dart`, `core/result/result.dart`.
- Gotchas: `HomePage` is a placeholder with `homeTitle`/`homeWelcome` strings and `test/features/home/view/home_page_test.dart` that will need updating. `assets/mock_api/` is already in `pubspec.yaml`. Only `get_products.json` exists as a mock, so no `GET /products/:id` fixture.

## API
| Method | Path | Request | Response |
|---|---|---|---|
| GET | /products | none | mock fixture envelope `{status, delay_ms, body: [Product...]}` |

## Test plan
Types: unit, widget
- Repository maps the fixture to 30 products; a malformed fixture returns a Failure.
- Cubit: loading -> success; repository failure -> error state with retry.
- Selecting the "Kitchen" chip shows only Kitchen products.
- Detail page shows "$12.00" for priceCents 1200.
- Repository caches the list: a second `getAll()` doesn't re-request. (suggested)
- `byId` with an unknown id returns a Failure. (suggested)
- Tapping the "Ask ShopMate" FAB opens the placeholder route. (suggested)

## Risks / open questions
- Changing the mock gate touches shared network code; production must stay unmocked (production.json has no flag).
- All data is invented; only the 12.00 detail case is fixed, so one product needs `priceCents: 1200` for the test fixture.
