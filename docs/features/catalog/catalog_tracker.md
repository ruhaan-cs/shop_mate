# Catalog · tracker

Status: `todo` · `doing` · `done` · `blocked`

| # | Task | Status | Note for next task |
|---|---|---|---|
| 1 | Mock gate + fixture | done | `assets/mock_api/get_products.json` is the envelope `{status, delay_ms, body: [30 products]}`; fields `id,name,category(lowercase: kitchen/kids/home/outdoor/tech),priceCents,description,tags`. Only P001 (Insulated Lunchbox) is `priceCents: 1200`. Mock now on in dev + staging (`Env.useMockApi && !Env.isProduction`). |
| 2 | Core catalog: model, repository, price format | done | `lib/core/catalog/`: `Product`, `Category`, `CatalogRepository(Dio)` (`getAll()`/`byId(id)` -> `Result`, registered in get_it; unknown id = `UnknownFailure`), `formatPrice(int cents)` -> "$12.00". Analyzer now excludes `*.g.dart`/`*.freezed.dart`. |
| 3 | Catalog list on Home | todo | |
| 4 | Category filter chips | todo | |
| 5 | Product detail page | todo | |
| 6 | Ask ShopMate FAB + placeholder route | todo | |
