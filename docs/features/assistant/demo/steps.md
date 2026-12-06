# Assistant: ask, streamed answer with product cards, open a product

Recorded by fledge `demo.dart` from real Marionette CLI results on 2026-12-06T21:22 (20s).

| # | Step | Command | Result |
|---|---|---|---|
| 01 | Catalog with the Ask ShopMate button | `set-device-config --reset --platform-brightness light` | ✓ Device config updated |
| 01 | Catalog with the Ask ShopMate button | `take-screenshots` | ✓ shots/01-catalog-with-the-ask-shopmate-button.png |
| 02 | Chat opens with starter questions | `tap --key open_assistant_fab` | ✓ Tapped element matching: {key: open_assistant_fab} |
| 02 | Chat opens with starter questions | `take-screenshots` | ✓ shots/02-chat-opens-with-starter-questions.png |
| 03 | Starter answer: cards and tok/s badge | `tap --key starter_chip_0` | ✓ Tapped element matching: {key: starter_chip_0} |
| 03 | Starter answer: cards and tok/s badge | `take-screenshots` | ✓ shots/03-starter-answer-cards-and-tok-s-badge.png |
| 04 | Tapping a card opens the product detail page | `tap --key product_card_P002` | ✓ Tapped element matching: {key: product_card_P002} |
| 04 | Tapping a card opens the product detail page | `take-screenshots` | ✓ shots/04-tapping-a-card-opens-the-product-detail-.png |
| 05 | Back returns to the chat with the answer intact | `press-back-button` | ✓ Back button pressed, route was popped |
| 05 | Back returns to the chat with the answer intact | `take-screenshots` | ✓ shots/05-back-returns-to-the-chat-with-the-answer.png |
| 06 | Off-catalog question gets the fixed reply, no cards | `enter-text --key chat_input --input asdfgh` | ✓ Entered text into element matching: {key: chat_input} |
| 06 | Off-catalog question gets the fixed reply, no cards | `tap --key chat_send` | ✓ Tapped element matching: {key: chat_send} |
| 06 | Off-catalog question gets the fixed reply, no cards | `take-screenshots` | ✓ shots/06-off-catalog-question-gets-the-fixed-repl.png |
| 07 | Large text (1.5x) stays usable | `set-device-config --text-scale 1.5` | ✓ Device config updated |
| 07 | Large text (1.5x) stays usable | `take-screenshots` | ✓ shots/07-large-text-1-5x-stays-usable.png |
| 08 | Reset | `set-device-config --reset` | ✓ Device config reset to platform defaults |

App logs: no exceptions or overflow errors.
