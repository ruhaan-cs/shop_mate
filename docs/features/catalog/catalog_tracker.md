# Catalog · tracker

Status: `todo` · `doing` · `done` · `blocked`

| # | Task | Status | Note for next task |
|---|---|---|---|
| 1 | Mock gate + fixture | done | `assets/mock_api/get_products.json` is the envelope `{status, delay_ms, body: [30 products]}`; fields `id,name,category(lowercase: kitchen/kids/home/outdoor/tech),priceCents,description,tags`. Only P001 (Insulated Lunchbox) is `priceCents: 1200`. Mock now on in dev + staging (`Env.useMockApi && !Env.isProduction`). |
| 2 | Core catalog: model, repository, price format | done | `lib/core/catalog/`: `Product`, `Category`, `CatalogRepository(Dio)` (`getAll()`/`byId(id)` -> `Result`, registered in get_it; unknown id = `UnknownFailure`), `formatPrice(int cents)` -> "$12.00". Analyzer now excludes `*.g.dart`/`*.freezed.dart`. |
| 3 | Catalog list on Home | done | `lib/features/catalog/`: `CatalogCubit(repo).load()` (states initial/loading/success(products)/failure), `CatalogPage` (provides cubit, embedded as Home body), `CatalogView`, `ProductTile` (key `product_tile_<id>`, no onTap yet), `CategoryUi` ext (`icon`, `label(l10n)`) in `view/widgets/category_ui.dart`; l10n `catalogEmpty`, `category*` added. Tests that build Home call `stubCatalogRepository()` (`test/helpers/stub_catalog.dart`). Home has no FAB yet. |
| 4 | Category filter chips | done | `CatalogState.success(products, {Category? selected})` holds the *filtered* list; `CatalogCubit.select(Category?)` (null = All) filters from the cubit's cached full list. `CategoryChips` (`view/widgets/`) sits above the list in `CatalogView`; l10n `categoryAll` added. Tile `onTap` still missing (task 5). |
| 5 | Product detail page | done | Route `/products/:id` (`ProductDetailPage.path`, `.location(id)`) in `app_router.dart`; `ProductDetailCubit(repo, id).load()` in `lib/features/catalog/`, tile `onTap` does `context.push`. No new l10n strings; no cubit unit test (not in the plan, suggested). Home still has no FAB (task 6). |
| 6 | Ask ShopMate FAB + placeholder route | done | `HomePage` has the `open_assistant_fab` extended FAB that does `context.push('/assistant')` (path string, no feature import); `AssistantPage` (`.path`, key `assistant_page`) in `lib/features/assistant/view/` is the placeholder SHOP-2 replaces; l10n `assistantTitle`/`assistantComingSoon`. Gotcha: the FAB overlaps the bottom of the list (no bottom padding on `catalog_list`). |
