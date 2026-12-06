# Shop Mate

Shopping companion with local LLM

Built with the **fledge** workflow. Rules live in `.claude/rules/` and load automatically.

## Stack
Flutter (pinned in `.fvmrc`) · Cubit by default, Bloc when needed · freezed + json_serializable · Dio · go_router · get_it · crash tool via `reportError()` (see Project notes). Machine-readable profile (hooks and skills read it): `.claude/fledge.json`.

## Layout
- `lib/core/`: shared infra (network, di, router, env, storage, result, theme, widgets)
- `lib/features/<feature>/`: `data/` (models, repository) · `cubit/` or `bloc/` · `view/` (page, view, widgets)
- `docs/features/<feature>/`: `<f>_plan.md`, `<f>_tasks.md`, `<f>_tracker.md`, `<f>_debrief.html`

<important if="you changed, created or deleted any file">
- Don't commit or stage (`git add`). The developer reviews the uncommitted diff in the IDE.
- End your reply with the changed files and a suggested conventional commit message, e.g. "Left uncommitted for your review. Suggested: `fix(cart): include the first item in the total`". Commit only when asked.
</important>

<important if="you are about to run git reset, checkout, restore, clean or stash, or delete a file you didn't create">
- Stop: that can destroy the developer's uncommitted work. Undo your own change by editing it back; otherwise ask first.
</important>

<important if="you need to run, build, test, analyze or generate code">
Always through fvm:
- Run: `fvm flutter run --flavor development -t lib/main_development.dart --dart-define-from-file=env/development.json`
- Codegen: `fvm dart run build_runner build -d`
- Analyze: `fvm flutter analyze`
- Test: `fvm flutter test`
- Goldens update: `fvm flutter test --update-goldens --tags golden`

Flavors: `development`, `staging`, `production`. Each has `lib/main_<flavor>.dart` and `env/<flavor>.json`.
</important>

<important if="you are building or checking UI">
App settings (skills read these; change them here when the app changes):
- Dark mode: supported
- Large text: supported (screens must stay usable at 1.5× text scale)
- Designs: a figma.com link anywhere → `figma-frames` skill (frames cached in `docs/design/`, never fetched twice).
</important>

<important if="you are starting a feature, a task, a small fix or a release">
- New feature: `/fledge:plan-feature <name>` → then `/fledge:next-task <name>` once per task, fresh session each time.
- Small work (bug, design tweak, enhancement): `/fledge:ticket <rough description>`.
- Feature finished: `/fledge:debrief <name>`. PR: `/fledge:pr`.
- Before a release: `/fledge:store-ready`, then `/fledge:release`. Health check any time: `/fledge:doctor`.
</important>

## Project notes
<!-- Facts specific to this app: API quirks, product decisions, gotchas. Keep it short. -->
- Crash tool: not set up yet (reportError only logs)
- Android Gradle wrapper pinned to 9.5.0 (not Flutter's template 9.1.0) because 9.1.0 could not be downloaded behind the network's TLS proxy; `android.builtInKotlin=false` matches Flutter 3.44.9's template (plugins still apply kotlin-android).
- `flutter run` (3.44.9) never prints "Debug service listening". It prints "A Dart VM Service on <device> is available at: http://127.0.0.1:<port>/<token>/" and a DevTools line containing `uri=ws://127.0.0.1:<port>/<token>/ws`. Wait for `Dart VM Service.*available at`, and also for `Exception|FAILED|Could not build`, with a deadline.
