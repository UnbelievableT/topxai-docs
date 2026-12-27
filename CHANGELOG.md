# Changelog

Every dated change to TopxAI; also at https://api.topxai.xyz/changelog with an RSS feed at https://api.topxai.xyz/changelog/feed.xml.

## 2026-12-24 · 2K and 4K images cost more

Three image prices went up on December 24:

- `topx-image`: 2K and 4K.
- `topx-image-fast`: 4K.

A 1K image from either model, a 2K image from `topx-image-fast` and the input images of an edit cost what they did before. A larger picture takes more work to make, and the earlier prices did not reflect that. All three are still lower than they were before December 23.

You pay for the size class of the image you get. If a smaller picture is enough, ask for it with `size`; [Image generation](docs/image-generation.md) lists the sizes. Every amount is on the [price list](https://api.topxai.xyz/pricing).

## 2026-12-23 · Monthly plans: new credit amounts at the same prices

**The credit in monthly plans has changed.** Each plan still gives more credit than it costs, by a smaller share than before:

| Plan   | Before | Now  |
| ------ | ------ | ---- |
| Origin | +20%   | +15% |
| Pro    | +30%   | +20% |
| Max    | +60%   | +25% |
| Ultra  | +70%   | +30% |

**What stays the same.** Monthly prices, the perks of each tier, the cloud computer in Max and Ultra, and the way credit unlocks: a quarter each week.

**When it applies.** New subscriptions get the new credit from their first month. A month that is already running keeps the credit it started with; the next renewal gives the new amount.

The change follows the [new model prices](https://api.topxai.xyz/changelog#topx-cub-and-new-models) of the same day. The plans are on [topxai.xyz](https://topxai.xyz/pricing), and [Monthly plans](docs/monthly-plans.md) explains how the credit works.

## 2026-12-23 · topx-cub, and new models behind six TopxAI IDs

**topx-cub is new.** It is the TopxAI model for the hardest work: long agent runs, large codebases, deep research and problems that need the most careful reasoning. It takes text, images and PDF documents, has a 1M-token context and up to 128K tokens of output, and works on `/v1/messages`, `/v1/chat/completions` and `/v1/responses`. A key on the Auto route reaches it already.

**New models, more standbys.** `topx-pip`, `topx-arc`, `topx-orb`, `topx-orb-cyber` and `topx-preview` now run on new sets of models, with more standbys when the first one cannot answer. The model IDs stay the same. A conversation with a picture stays on models that read pictures, and on `topx-arc`, `topx-orb` and `topx-cub` one with a PDF document stays on models that read PDF.

**Prices changed.** Input and output on `topx-arc` and `topx-orb`, output on `topx-pip`, the Cyber models, `topx-decision` and 4K images now cost less. Cached input on `topx-arc` and `topx-orb`, input on `topx-pip`, `topx-preview`, `topx-video` and 1K images cost more. The [price list](https://api.topxai.xyz/pricing) has every amount.

**Video.** `topx-video` works again after an outage of its line, on a new line with a second model behind it. These details changed:

- The `5:2` shape is gone; eight shapes are left.
- A silent clip (`"generate_audio": false`) is at least 2 seconds long and cannot be combined with keyframes, voices, the `3:2` and `2:3` shapes, or a first or last frame beside reference images. `21:9` needs 2 seconds or more and takes no keyframes or voices.
- A field the endpoint does not know now answers 400 instead of being passed on.

The [video guide](docs/video-generation.md) lists every rule. A request that breaks one is refused before anything is charged.

**Cyber models.** `topx-pip-cyber`, `topx-arc-cyber` and `topx-orb-cyber` all read images now, as base64 data or as http(s) links, and all three take `/v1/responses`. On `topx-arc-cyber` a forced `tool_choice` is no longer honoured; send `auto`. Details are on [Cyber models](docs/cyber-models.md).

**Later the same day.** `topx-pip` and `topx-arc` each got a more capable model in first place; their prices did not change. Both now cache prompts by themselves, so a request needs no `cache_control` breakpoints, and a one-hour cache is no longer promised on them ([prompt caching](docs/prompt-caching.md)). `topx-pip` reads PDF documents now. `topx-arc-cyber` moved to a more capable model, with a second one behind it. Its price went up with it, above the one shown earlier in the day. `topx-image-fast` got one more standby, so a 4K image and the input images of an edit cost more than earlier in the day; its 1K and 2K prices did not change. The amounts are on the [price list](https://api.topxai.xyz/pricing).

## 2026-12-23 · Web search on Chat Completions and Responses: up to 20 searches per request

On `/v1/chat/completions` and `/v1/responses`, a request to `topx-pip`, `topx-arc` or `topx-orb` may now run up to 20 web searches. The limit was 5, which could end the research for a harder question too early.

The model still decides how many searches a question needs, and most need one or two. The fee per search is the same, and you pay only for the searches that ran, so a request pays for at most 20. To use fewer, say so in the prompt. On `/v1/messages`, `max_uses` still sets the limit.

[Web search](docs/web-search.md) has the details.

## 2026-12-22 · The TopxAI Models MCP server is retired

The TopxAI Models MCP server at `https://api.topxai.xyz/mcp/models` is retired, together with its `list_models`, `ask_model` and `judge` tools. Every request to that address now answers `410 Gone`, with or without a key, and nothing is charged. A client that still has it configured shows the server as failed; remove the `topxai-models` entry from its MCP settings.

The text models have not changed: call them through the [API](docs/api-reference.md) with the same key and the same prices, or use them in the [TopxAI desktop app](https://api.topxai.xyz/downloads). `topx-decision` keeps its HTTP endpoint; see [the decision model](docs/decision-model.md).

The Fast decisions skill worked through the `judge` tool, so it leaves the skill library too: it is no longer listed in the store, and TopxAI Desktop stops installing it from 1.68.6.

The image and video servers (`/mcp/images` and `/mcp/videos`) work as before. [Hosted MCP servers](docs/mcp-servers.md) shows how to set them up.

## 2026-12-22 · topx-arc and topx-orb run newer models at the same prices

`topx-arc` and `topx-orb` now answer from newer models. The model IDs, the prices, the 1M-token context and the 128K output limit are unchanged, so nothing needs to change in most apps.

Three details to know:

- **Default effort.** A `topx-arc` request that names no reasoning effort now runs at `medium`; it ran at `high` before. Send `high` to keep the old depth. `topx-orb` already ran at `medium`.
- **Reasoning stays on.** On `topx-arc`, `thinking: {"type": "disabled"}` or `reasoning_effort: "none"` now means the least reasoning (`low`), as it already did on `topx-orb`. The few tokens it reasons with are billed as output.
- **JSON schemas.** An answer that never matches your JSON schema can now end early, cut or empty: `stop_reason` is `schema_enforcement_failed` on `/v1/messages`, `finish_reason` is `length` on `/v1/chat/completions`, and `status` is `incomplete` on `/v1/responses`. Check it before you parse the JSON. On `/v1/messages`, a schema with keywords outside JSON Schema, such as `nullable`, is refused with a 400; write `"type": ["string", "null"]` instead. On the other two endpoints TopxAI converts them for you.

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
