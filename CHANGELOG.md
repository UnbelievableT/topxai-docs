# Changelog

Every dated change to TopxAI; also at https://api.topxai.xyz/changelog with an RSS feed at https://api.topxai.xyz/changelog/feed.xml.

## 2026-12-21 · Fewer refused requests: inline images and tool conversations

Three fixes for the API. Prices and charges do not change.

- **Inline images and files.** On `/v1/chat/completions` and `/v1/responses`, base64 data without its closing `=`, or with line breaks or spaces around it, is now read like any other. `topx-arc` and `topx-orb` also read the URL-safe alphabet; `topx-pip` and `topx-preview` still refuse it with a 400. Before, some of these failed with a 500 error. Data that is really broken gets a 400, and TopxAI does not retry it.
- **Tool conversations on `topx-pip` and `topx-preview`.** A conversation whose earlier tool calls carry no reasoning, because it began on another model or the client left the reasoning out, used to fail with a 400. It now goes through on all three endpoints.
- **Thinking tokens.** Some models reported 0 `reasoning_tokens` on Chat Completions and Responses even when they had thought first. The usage now shows the real number. These tokens were already part of the output count, so you pay the same.

## 2026-12-21 · TopxAI chat searches the web on topx-pip, topx-arc and topx-orb

In TopxAI's chat on the web and in the app, `topx-pip`, `topx-arc` and `topx-orb` now search the web. There is nothing to turn on: the model decides whether a question needs a search, and a message answered without one pays no search fee.

- The answer says how many searches ran and lists the pages it cites. Each search costs the fee on the [pricing page](https://api.topxai.xyz/pricing) and shows in your usage log.
- On `topx-pip`, chat messages go to the model of the entry that searches, at `topx-pip`'s price.
- If no model that searches can answer at that moment, another model of the entry answers without a search, so the message still gets a reply.

[Web search](docs/web-search.md) has the details.

## 2026-12-21 · topx-image-fast: a new first model, and 1K at $0.04

Both TopxAI image models now try a new image model first. When it cannot make your image, for example a transparent background, a GIF or an edit with more than 14 images including the mask, the request goes to the model used before. What you pay depends on the entry, not on the model that answers.

- `topx-image-fast`: 1K is now $0.04 per image (it was $0.03). 2K stays at $0.05 and 4K at $0.20.
- `topx-image`: unchanged at $0.03, $0.05 and $0.20.
- Edit inputs keep their rate per million input image tokens.

The new first model ignores `quality`. Without `output_format` an image can come back as a JPEG or a PNG; name `output_format` (png, jpeg or webp) and you get that format, at the same price. `generate_image` takes `output_format` too. For several images, set [`n`](https://api.topxai.xyz/changelog#topx-image-several). Prices are on the [price list](https://api.topxai.xyz/pricing), and [Image generation](docs/image-generation.md) has the request formats.

## 2026-12-21 · Several images in one image request

An image request to `topx-image` or `topx-image-fast` with `n` above 1 now returns that many images. TopxAI makes each image with its own request, up to four at a time, and sends each one as soon as it is finished. Before, the models behind both entries returned one image whatever `n` said.

- `n` now accepts 1 to 10. A larger `n` is refused before anything is charged.
- Each image falls back to another model and is charged on its own. If one fails, the others still arrive, and you pay only for the images returned.
- The answer ends with `images_failed`, the number of failed images, and `request_ids`, each image's request ID as your usage log shows it. The first version of this feature sent them in the `X-TopxAI-Images-Failed` and `X-TopxAI-Request-Ids` headers, which are gone.
- An edit sends its input images with each image, so the input image charge applies to each one.
- `stream: true` works too: the events of each image arrive as they are made, and an `images.summary` event with the same two fields comes before `data: [DONE]`.

Prices per image are unchanged. [Image generation](docs/image-generation.md) has the details.

## 2026-12-21 · topx-pip, topx-arc and topx-orb search the web

`topx-pip`, `topx-arc` and `topx-orb` now run the web search a request asks for. Such a request goes to the first model of the entry whose line runs searches, and if that model's lines fail it moves on only to another model that searches. Until now a search sent to `topx-pip` was answered without one, because the first model behind it does not search.

- `capabilities.web_search` in the live list at `GET https://api.topxai.xyz/api/pricing` is `true` for the three models. The Cyber models and `topx-preview` still do not search and list no search fee.
- On `topx-pip` a request with a search can be answered by a different model than a request without one. What you pay is still the entry's price.
- Each search that runs costs the fee on the [price list](https://api.topxai.xyz/pricing), unchanged; a request without a search pays none.
- If no model that searches has a line in service, the request is answered without a search, without the fee, and with the header `X-TopxAI-Web-Search: unavailable`.

[Web search](docs/web-search.md) shows how to ask for a search on each endpoint.

## 2026-12-21 · Web search on Chat Completions and Responses: a paused answer now goes on by itself

On a long search, `topx-pip`, `topx-arc` and `topx-orb` sometimes pause between searches. On `/v1/messages` you continue such an answer by sending it back. `/v1/chat/completions` and `/v1/responses` cannot carry what you would send back, so until now the answer stopped there, as if it had hit the output limit.

Now TopxAI continues the answer itself, up to three times, and streams the rest into the same answer: one answer, one finish, with the sources of every part. Each part is billed for its own tokens and searches. Chats in the web edition and the mobile app get this without an update.

[Web search](docs/web-search.md) has the details.

## 2026-12-21 · Web search on topx-pip, topx-arc and topx-orb: a clear signal when it fails, and at most 5 searches on Chat Completions and Responses

Web search on `topx-pip`, `topx-arc` and `topx-orb` is easier to rely on in your own apps:

- When a request asks for a search and none of the models that search can answer it, the error response now carries `X-TopxAI-Web-Search: failed`, so an app that can search on its own knows to send the turn again with its own search. An error caused by the request itself has no such header.
- `capabilities.server_web_search` in `GET /api/pricing` says an entry runs the Messages search tool exactly as the format defines it, with its `server_tool_use` and `web_search_tool_result` blocks, citations and `pause_turn` continuation.
- On `/v1/chat/completions` and `/v1/responses`, which have no field for a limit, a request searches at most 5 times, and pays for at most 5 searches. On `/v1/messages`, `max_uses` still sets the limit.

[Web search](docs/web-search.md) has the details.

## 2026-12-05 · TopxAI models: one set of topx- IDs

Every TopxAI model now has an ID that starts with `topx-`, and each ID has one price, shown on the [price list](https://api.topxai.xyz/pricing).

- Text: `topx-pip`, fast and low-cost for everyday tasks; `topx-arc`, balanced for coding, analysis and agents; `topx-orb`, the most capable, for the hardest tasks; and `topx-preview`, for trying a new model early.
- Cyber: `topx-pip-cyber`, `topx-arc-cyber` and `topx-orb-cyber`, text models with the refusal alignment removed, privately deployed by TopxAI on TopxAI's own compute cluster. Calling them needs the cyber tag or an active Max or Ultra plan; see [who can call them](https://api.topxai.xyz/docs/cyber-models#who-can-call-them).
- Images: `topx-image-fast` and `topx-image`, for generating and editing images, billed per image.
- Video: `topx-video`, for video from text or an image, billed per second.
- Decision: `topx-decision`, typed judgments through `POST /v1/systemone`, billed per input token; see [TopxAI Decision](docs/decision-model.md).

Other model IDs are no longer offered. A request that names one gets HTTP 403 with the reason `model_upgrade_required`, and nothing is charged. Use a `topx-` ID in your requests and tool settings: [TopxAI models](docs/topxai-models.md) lists what each one accepts. In TopxAI Desktop, [update](https://api.topxai.xyz/downloads) to the latest version and choose a `topx-` model.
