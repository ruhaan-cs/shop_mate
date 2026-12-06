# Assistant · tasks

<!-- Written once by /fledge:plan-feature. Change only when the plan changes. -->

## 1. LlmEngine, FakeLlmEngine, env key and DI
`lib/core/llm/`: `LlmEngine` (ticket interface + `isLoaded`), `FakeLlmEngine` (starts loaded, canned answers with `[[P00x]]` ids, ~30 ms per word, cancelable, can be told to throw), `kModelExpectedBytes` = 554661246 and the model file name. `Env.llmEngine` reads `LLM_ENGINE`; add it to the three `env/*.json` (`fake` in development, `gemma` in staging/production). Register the engine in get_it: fake for `fake`; for `gemma` a clear `UnimplementedError` until task 6.
- Done when: app boots in development with the fake engine registered; `fvm flutter analyze` is clean.
- Tests: unit: FakeLlmEngine streams its chunks in order and `cancel()` stops the stream.
- Depends on: none
- Touches: lib/core/llm/, lib/core/env/, env/, lib/core/di/

## 2. Retriever, PromptBuilder, answer parser
Pure Dart in `lib/features/assistant/data/`: `Retriever` (keyword overlap on name/category/tags/description, lowercase + plural stripping, top 5), `PromptBuilder` (system rules + `[[ID]] Name | Category | tags` lines without prices + last 4 messages + question), answer parser (`[[ID]]` -> ids, plus a display-text function that hides complete and trailing unfinished `[[`).
- Done when: the three classes work on the catalog fixture products with no Flutter imports.
- Tests: unit: "lunchbox for school" ranks lunchbox products first; "asdfgh" -> empty list; PromptBuilder has exactly the retrieved products and at most 4 turns; "Try [[P003]] or [[P999]]" -> P003 only.
- Depends on: none
- Touches: lib/features/assistant/data/

## 3. ChatCubit
`ChatCubit(engine, catalogRepository)` with `SafeRun`: `send(text)` trims and rejects empty/over 300 chars, retrieves, builds the prompt, streams chunks, parses ids into cards (unknown ids dropped + `appLog`), computes tok/s, `stop()` keeps partial text, errors never leave it stuck. Empty retrieval skips the engine and answers with the fixed reply. `close()` cancels the engine. History stays in memory.
- Done when: a cubit driven by `FakeLlmEngine` goes send -> streaming -> done with cards and tok/s.
- Tests: unit: send -> streaming -> done; Stop mid-stream -> stopped with partial text; engine throws -> error state; empty retrieval skips the engine, fixed reply, no cards.
- Depends on: 1, 2
- Touches: lib/features/assistant/cubit/

## 4. Chat view and gate page
Replace the placeholder: `AssistantPage` (gate, key `assistant_page`) shows `ChatView` when `engine.isLoaded` (setup view comes in task 5). `ChatView`: message list (`chat_message_<index>`), `chat_input` (max 300), `chat_send`, `chat_stop`, streaming text with hidden ids, product cards (`product_card_<id>`, name + price from the catalog, tap pushes `/products/<id>`), `tokens_per_sec_badge`. en + es strings, 48dp targets, semantics.
- Done when: in development the FAB opens the chat, a question streams, cards appear and open the detail page, the badge shows.
- Tests: widget: send shows streaming then final message and cards; Stop visible only while generating; chat view at 1.5x text scale doesn't overflow; Home FAB test still finds `assistant_page`.
- Depends on: 3
- Touches: lib/features/assistant/view/, lib/l10n/arb/, test/features/home/

## 5. Model setup cubit and screen
`ModelSetupCubit` + `ModelSetupView` (`model_setup_page`, `model_status`, `model_load_button`): missing (path + Finder and `xcrun devicectl device copy to` instructions), size mismatch error, loading with progress (indeterminate if none), ready, load error with Retry, Re-check and re-check on resume. Path = `<getApplicationDocumentsDirectory()>/<file name>` (needs `path_provider` if not already available). The gate shows setup until ready, then chat. Fake mode skips the file check.
- Done when: with a stubbed engine and file checker, the gate shows setup, loads, then switches to chat.
- Tests: unit: file missing -> missing with the path; load succeeds -> ready; size mismatch -> error. widget: each status renders; Load button disabled while loading.
- Depends on: 1, 4
- Touches: lib/features/assistant/cubit/, lib/features/assistant/view/, pubspec.yaml, lib/l10n/arb/

## 6. GemmaLlmEngine and iOS setup
Look up `flutter_gemma` and `flutter_gemma_mediapipe` with Context7 first. Add the packages, `GemmaLlmEngine` (`FlutterGemma.initialize` with the MediaPipe engine, install from file, GPU preferred with CPU fallback, temperature 0.2, topK 40, max tokens 256, context 1024-2048, stateless session per `generate`, `cancel`, `dispose`). iOS: deployment target 16.0 in the Xcode project (and Podfile if generated), static linkage, `UIFileSharingEnabled` + `LSSupportsOpeningDocumentsInPlace`, memory entitlements in `Runner.entitlements` (drop them if a free Apple ID can't sign). Register it in get_it for `LLM_ENGINE=gemma`.
- Done when: staging build on the iPhone 16 shows setup (missing), loads the copied model, streams an answer with catalog cards and a badge, also in airplane mode (manual check on device).
- Tests: none (real engine needs the device)
- Depends on: 1, 5
- Touches: pubspec.yaml, lib/core/llm/, lib/core/di/, ios/

## 7. UX picks: starter questions and auto-scroll
Empty chat shows 3 tappable starter chips that send the question. The list follows the latest token, stops following when the user scrolls up, and Send or Stop re-enables it.
- Done when: tapping a chip sends it; the list follows streaming and stops after a manual scroll up.
- Tests: widget: chip tap sends its text; chips hidden once there are messages.
- Depends on: 4
- Touches: lib/features/assistant/view/, lib/l10n/arb/

## 8. Performance picks: throttled streaming and non-blocking load
`ChatCubit` batches chunks and emits about every 50 ms, flushing on done or stop; only the last bubble rebuilds (`BlocSelector`, `const`). Confirm in the `flutter_gemma` docs and on the iPhone that `load` doesn't freeze the UI and that progress reaches the setup screen.
- Done when: fewer cubit emissions per answer than chunks; the setup progress bar animates on the iPhone while loading.
- Tests: unit: many chunks produce far fewer emissions and the final text is complete.
- Depends on: 3, 4, 6
- Touches: lib/features/assistant/cubit/, lib/features/assistant/view/

## 9. Privacy and observability picks
Content-free `appLog` lines at load start/done, send (`chars`, `products`), generate done (`chunks`, tok/s), cancel and dropped unknown ids. Nothing logs user text, prompts or model output, including `reportError` calls.
- Done when: all key steps log sizes and ids only.
- Tests: unit: capturing `appLog` during a send never contains the question text.
- Depends on: 3, 5, 6
- Touches: lib/core/llm/, lib/features/assistant/
