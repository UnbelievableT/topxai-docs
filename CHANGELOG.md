# Changelog

Every dated change to TopxAI; also at https://api.topxai.xyz/changelog with an RSS feed at https://api.topxai.xyz/changelog/feed.xml.

## 2026-12-02 · Claude Haiku 5.5 and Gemini 4 Neon join the catalogue

Two models join the catalogue, both at 80% of the provider's list price in every lane. Auto-route keys reach both without changes. A key on the Claude route reaches Haiku 5.5; Gemini 4 Neon needs a key on the new Gemini route or an Auto-route key. A key with an allowed-model list needs the new ID added.

## Claude Haiku 5.5

`claude-haiku-5-5` is sold on the Claude route (`claude-shared`), with the same backup line as the other Claude models. USD per million tokens, checked against [Anthropic's pricing page](https://platform.claude.com/docs/en/about-claude/pricing) on December 2, 2026:

| Category               | Prompt up to 100,000 tokens | Longer prompt | Anthropic list (up to / longer) |
| ---------------------- | --------------------------- | ------------- | ------------------------------- |
| Input                  | $0.08                       | $0.40         | $0.10 / $0.50                   |
| Output                 | $0.40                       | $2            | $0.50 / $2.50                   |
| Cache read             | $0.008                      | $0.04         | $0.01 / $0.05                   |
| Cache write, 5 minutes | $0.10                       | $0.50         | $0.125 / $0.625                 |
| Cache write, 1 hour    | $0.16                       | $0.80         | $0.20 / $1                      |

The prompt length counts input, cache-read and cache-write tokens together. From 100,001 tokens the whole request bills at the longer-prompt rates, five times the others, not only the part above the threshold. Web search costs $0.01 per search. The model has a 1M-token context and up to 128K output tokens.

Thinking is adaptive and on by default at `medium` effort; `low`, `high`, `xhigh` and `max` are the other levels. TopxAI removes `temperature`, `top_p` and `top_k`, which Haiku 5.5 accepts only at their defaults. On Chat Completions and Responses a manual thinking budget is converted to an effort level; a native Messages request keeps its `thinking` field as sent, and Anthropic answers `budget_tokens` with a 400. Code moving from Haiku 4.5 should also expect a 400 for an assistant prefill, and the same text counts as about 30% more tokens.

## Gemini 4 Neon

`gemini-4-neon` is Google's model, on a new route (`gemini-shared`, **Gemini · 80% of list price**): $2.40 input, $0.12 cache read and $12 output per million tokens, against Google's $3, $0.15 and $15, checked on [Google's pricing page](https://ai.google.dev/gemini-api/docs/pricing) on December 2, 2026. The price is the same at every prompt length.

It takes text and images, with a 1,048,576-token context and up to 65,536 output tokens. Reasoning effort is `low`, `medium` (default), `high` or `xhigh`. Call it on Chat Completions; a `/v1/messages` request is converted. Streaming and tool calls work, but a `tool_choice` that forces a call (`required` or a named function) is a 400; use `auto`. Caching is automatic, billed at the cache-read price with no cache-write charge. It does not search the web: such a request is answered without a search and carries the header `X-TopxAI-Web-Search: unavailable`.

Gemini 4 Neon has a backup line at the same price, used only when the main line fails before answering. That line adds about 9,500 input tokens of its own to each request it serves, usually about 7,400 of them billed as cache reads: about $0.006 a request. The [model guide](docs/gemini-4-neon.md) has the details.

## 2026-11-29 · A request is charged at least its list price

From November 29, 2026, each request is charged the larger of two amounts: its list price, the price on the **Models** page as before, and what the line that served it charged TopxAI for it. The lines' charges change from time to time. While a line charges less than the list price, which is the usual case, nothing changes for you. When a line charges more, the request is charged the line's amount, so the list price is now the least a request costs.

- The comparison covers the whole request: every token lane, the long-context tier, web searches, images and video seconds, and the backup price when a standby answers. The [MCP](https://api.topxai.xyz/mcp) call fee is TopxAI's own and is added on top, as before.
- Plan credit pays the same amount your balance would.
- The line's rates are captured with the price before the request is sent, so a later change never touches a request in flight. Requests settled before November 29 are not changed.
- In **Billing Details** of the [usage log](docs/reading-your-usage-log.md), a request charged this way lists its list-price lines and subtotal, then a **Line charge above the list price** line.

[How requests are billed](docs/how-requests-are-billed.md) explains the rule, and the [user agreement](https://api.topxai.xyz/user-agreement) states it from the same day. You do not need to change anything in your requests.

## 2026-11-20 · New prices for Jev and kimi-k3.1-pro-Abliterated

From November 20, 2026, two models change price. USD per million tokens, input / cache read / output:

| Model                       | Before                 | From November 20       |
| --------------------------- | ---------------------- | ---------------------- |
| `jev-1.14.0`                | $0.055 / $0.055 / free | $0.084 / $0.084 / free |
| `kimi-k3.1-pro-Abliterated` | $3.25 / $0.325 / $6.50 | $5.00 / $0.50 / $10.00 |

Jev's standby line, which answers only when the main line fails before it answers, no longer has a price of its own. It billed $0.058 per million input tokens; from November 20 a request it serves bills the same $0.084 as the main line. `kimi-k3.1-pro-Abliterated` keeps one price at every hour, with no cache-write lane and no long-context tier.

Model IDs, routes (`typesafe-official`, `kimi-official`), limits and request formats stay the same. A request accepted before the change keeps the price captured when it was accepted. Historical charges are not recalculated.

## What to do

Nothing changes in your requests. If you keep a budget or a cost estimate for either model, update it with the prices above. The [Jev pricing page](https://api.topxai.xyz/pricing/jev-1.14.0), the [kimi-k3.1-pro-Abliterated pricing page](https://api.topxai.xyz/pricing/kimi-k3.1-pro-abliterated) and `GET /api/pricing` show the current prices.

Because fine-tuning may affect safety alignment, `kimi-k3.1-pro-Abliterated` may produce biased, offensive or locally unlawful content. Users bear full responsibility for compliance and legal consequences. The [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md) applies to every model.

## 2026-11-20 · One-hour cache writes bill at the one-hour price the provider reports

With this release, a Claude cache write the provider reports as a one-hour write bills at the one-hour price, whatever duration your request asked for. TopxAI follows the provider's own count, as it did before 2026-11-19. Reads of that cache bill at the cache-read price as before.

Requests accepted between the release on 2026-11-19 at 14:40 UTC and this one billed such writes at the tier the request asked for: the five-minute price with five minutes, TopxAI's automatic cache included, and the input price with no cache. Their charges stand, and the [usage log](docs/reading-your-usage-log.md) still prices them that way. [Prompt caching](docs/prompt-caching.md) has the details.

## 2026-11-20 · Plan credit pays list price on every model

From November 20, 2026, plan credit pays every request at its list price, the same price your balance pays, on every model and on main and backup lines alike. Until now a few models and backup lines used plan credit at a multiple of their list price, from ×1.25 to ×3, and a backup line without a multiple of its own used ×2. Those subscription multipliers are gone.

A request accepted before the change settles at the multiplier it reserved, and the [usage log](docs/reading-your-usage-log.md) still shows that multiplier on it.

Nothing changes on your side. [Monthly plans](docs/monthly-plans.md) explains how plan credit unlocks and what it pays for.

## 2026-11-19 · kimi-k3.1-pro-Abliterated replaces kimi-k3.1-pro

On November 19, 2026 the Kimi line moves to an abliterated model, deepseek-flash-Abliterated moves to a faster deployment at lower prices, and the four Abliterated models start each request with a short TopxAI deployment note.

## kimi-k3.1-pro-Abliterated

`kimi-k3.1-pro-Abliterated` is Moonshot's Kimi K3.1 Pro with the refusal alignment removed, on a private deployment. It replaces `kimi-k3.1-pro` on the same `kimi-official` route, so existing Kimi and Auto-route keys reach it. The old ID returns 403 from now on, with no alias; `/pricing/kimi-k3.1-pro` and the old guide redirect to the new pages.

USD per million tokens, input / cache read / output:

| Model                       | Price                  |
| --------------------------- | ---------------------- |
| `kimi-k3.1-pro-Abliterated` | $3.25 / $0.325 / $6.50 |
| `kimi-k3.1-pro` (retired)   | $0.50 / $0.30 / $5.00  |

Context (1,048,576 tokens), maximum output (131,072), image input and the reasoning efforts (`low` by default, `high`, `max`) stay as they were. In TopxAI's tests `stop` and `json_schema` now work on this model; the [guide](docs/kimi-k3-1-pro-abliterated.md) lists the parameters. The model has no standby deployment, so the backup price of the old model no longer applies: a request the deployment cannot answer fails and is not charged. It joins the Abliterated group on the price list and carries the same compliance notice as the other Abliterated models.

## deepseek-flash-Abliterated

`deepseek-flash-Abliterated` now runs on a faster private deployment. Its price falls from $0.42 / $0.105 / $1.50 to $0.36 / $0.075 / $1.35. The model ID, limits, reasoning settings and the backup price ($1.30 / $0.15 / $2.60) do not change.

## Deployment note on the Abliterated models

Every request to `GLM-5.3-Abliterated`, `GLM-5.3-Flash-Abliterated`, `kimi-k3.1-pro-Abliterated` and `deepseek-flash-Abliterated` now starts with a note from TopxAI, ahead of your own system prompt. It names the model and says that TopxAI runs it on a private deployment. When a user asks who the model is, who hosts it or how to deploy such a model privately, the model adds one sentence saying that TopxAI privately deployed it and that private deployments can be requested at support@topxai.xyz. Otherwise it does not mention the note, and a name or persona set in your system prompt is kept. The note is about 190 tokens, billed as input, and usually a cache hit after the first request.

## What to do

- Replace `kimi-k3.1-pro` with `kimi-k3.1-pro-Abliterated` in client configurations, and add the new ID to any key whose model list names the old one. TopxAI does not change key allowlists for you.
- Update budgets for the new Kimi and Flash prices. A request accepted before the change keeps the price captured when it was accepted.

Because fine-tuning may affect safety alignment, the model may produce biased, offensive or locally unlawful content. Users bear full responsibility for compliance and legal consequences. This notice applies to all four Abliterated models; the [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md) applies to every model.

## 2026-11-19 · One-hour cache writes you did not ask for bill at the tier you asked for

From the release on 2026-11-19 at 14:40 UTC, a Claude cache write the provider reports as a one-hour write when your request did not ask for an hour bills at the tier you asked for: the five-minute price when you asked for five minutes, TopxAI's automatic cache included, and the input price when you set no cache and declined the automatic one with `X-TopxAI-Prompt-Cache: off`. Only a request that asks for a one-hour cache pays the one-hour price. Reads of that cache bill at the cache-read price as before.

A provider sometimes keeps part of a long prompt for an hour on its own; before this release such writes were charged at the one-hour price. The [usage log](docs/reading-your-usage-log.md) prices those writes at the tier they billed at and says why, and [prompt caching](docs/prompt-caching.md) has the details.

## 2026-11-18 · GPT-6.2 Astra and GPT-6.2 Sol replace the previous versions

Use `gpt-6.2-astra` in place of `gpt-6-astra` and `gpt-6.2-sol` in place of `gpt-6.1-sol`. Update your client's model setting and any model allowlist on your key. The old IDs return HTTP 403 with `permission_denied`.

Per million ordinary input / output tokens, Astra now costs $4 / $20 on the shared route and $7.20 / $36 on the official route. Sol stays at $1 / $5 and $1.80 / $9 on those routes. Both models use whole-request long-context rates above 272,000 input tokens. Use Responses for function calling. [Migration guide and cache prices](https://api.topxai.xyz/blog/gpt-6-2-astra-and-sol)

## 2026-11-18 · Claude, OpenAI and Grok: one route each at 80% of list price

From November 18, 2026, Claude, OpenAI and Grok models are sold on one route per provider, at 80% of the provider's list price in every lane: input, output, cache read and cache write. Every price table on the site now shows the provider's list price next to the TopxAI price.

Per million input / output tokens: Claude Opus 5.5 $3.20 / $16, Claude Sonnet 5.5 $1.60 / $8, Claude Fable 5.2 $6.40 / $32, GPT-6.2 Astra $6.40 / $32, GPT-6.2 Sol $1.60 / $8, GPT-6.1 Terra $0.80 / $4 and Grok 4.7 $1.60 / $4.80. Until now the shared routes cost 50% of the list price and the official routes 90%. Long-context tiers keep the same ratio; web search stays at the provider's own price.

Keys on the former official routes (`claude-official`, `openai-official`) moved to their provider's route on their own, and Auto-route keys need no change. `grok-official` now carries only Grok Imagine Video, at unchanged per-second prices. The Claude models and GPT-6.1 Terra keep a backup line at the same price, which takes over when the main line fails before it answers; GPT-6.2 Astra, GPT-6.2 Sol and Grok 4.7 run on one line for now. Requests made before the change keep the prices recorded with them in the usage log. Prices of the GLM, Kimi, DeepSeek, Jev and image models did not change. [Routes and the auto route](docs/routes-and-the-auto-route.md)

## 2026-11-17 · Decline the automatic Claude prompt cache with one header

TopxAI turns on Claude's five-minute prompt cache for every Claude request that sets no cache of its own. That saves money on repeated prompts, but a prompt sent only once is billed as a cache write that is never read.

From November 17, 2026, a request with the header `X-TopxAI-Prompt-Cache: off` goes to Claude without that default, on `/v1/messages`, `/v1/chat/completions` and `/v1/responses`. Cache breakpoints you set in the request are kept, and any other value of the header leaves the default on. Requests without the header behave as before.

TopxAI Desktop now sends the header for its one-off prompts, such as chat titles. The [prompt caching guide](docs/prompt-caching.md) explains how cache reads and writes are billed.

## 2026-11-17 · Web searches are charged per search; GPT-6 and Grok can search

From November 17, 2026, a model that searches the web during a request pays a fee for each search, the same fee its provider charges: $0.01 per search on `claude-fable-5-2`, `claude-sonnet-5-5`, `claude-opus-5-5`, `gpt-6.2-astra`, `gpt-6.2-sol` and `gpt-6.1-terra`, and $0.005 on `grok-4.7`. The pages a model reads are billed as input tokens, as before. Token prices do not change.

The GPT-6 models and `grok-4.7` can now search: add the `web_search` tool on `/v1/responses`, or send `web_search_options` on `/v1/chat/completions`. Claude searches with Anthropic's `web_search_20250305` tool on `/v1/messages`. The other models do not search.

The usage log lists the searches of a request in **Billing Details**, and the model pages show each model's fee per 1,000 searches. A request that fails before any output is not charged for its searches. The [web search guide](docs/web-search.md) has an example.

## 2026-11-12 · Jev gets a backup line and a new price

From November 12, 2026, `jev-1.14.0` costs $0.055 per million input tokens, and output stays free. Before, it cost $0.04494. The model ID, the route (`typesafe-official`), the aliases `jev-latest` and `jev-preview`, the limits and the request format stay the same.

A request accepted before the change keeps the price captured when it was accepted. Historical charges are not recalculated.

## A backup line for Jev

Jev now runs on two lines. The main line calls TypeSafe's official API, as before. The second is a costlier standby serving the same model. If the main line fails before it answers, the request may move to the standby automatically, and that request is billed at the backup price: $0.058 per million input tokens, output free. This is rare. Until now such a request failed.

Your key and endpoint stay the same. A request that moved to the standby is marked **Backup deployment** in the [usage log](docs/reading-your-usage-log.md), and the price tables list the backup rate in a **Backup deployment** row under the model's price. On the standby, the gateway checks for known jailbreak templates before forwarding, as described in the [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md).

## deepseek-flash-Abliterated backup price

The backup price of `deepseek-flash-Abliterated`, charged only when its standby deployment answers because the main one failed, rises from $1.20 / $0.15 / $2.40 to $1.30 / $0.15 / $2.60 per million tokens (input / cache read / output). The main price does not change: $0.42 / $0.105 / $1.50.

No other model changes price.

## What to do

Nothing changes in your requests. On the API keys page the TypeSafe line's note now reads **Official key · fixed price**. If you keep a budget or a cost estimate for Jev, update it with the price above. The [Jev pricing page](https://api.topxai.xyz/pricing/jev-1.14.0), the [Jev guide](docs/jev-typesafe-system-one.md) and `GET /api/pricing` show the current prices.

Because fine-tuning may affect safety alignment, `deepseek-flash-Abliterated` may produce biased, offensive or locally unlawful content. Users bear full responsibility for compliance and legal consequences. The [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md) applies to every model.

## 2026-11-10 · New prices for the three Abliterated models

The three Abliterated models have new prices from November 10, 2026. Model IDs, route IDs, limits and reasoning settings stay the same, and no other model changes price.

## New prices

USD per million tokens on the main deployment, input / cache read / output:

| Model                        | Now                    | Before                |
| ---------------------------- | ---------------------- | --------------------- |
| `GLM-5.3-Abliterated`        | $3.00 / $0.45 / $6.00  | $2.00 / $0.30 / $4.00 |
| `GLM-5.3-Flash-Abliterated`  | $0.36 / $0.075 / $1.50 | $0.24 / $0.08 / $1.00 |
| `deepseek-flash-Abliterated` | $0.42 / $0.105 / $1.50 | $0.28 / $0.07 / $1.00 |

Input and output rise by half on all three models. Cache reads rise by half on `GLM-5.3-Abliterated` and `deepseek-flash-Abliterated`, and fall from $0.08 to $0.075 on `GLM-5.3-Flash-Abliterated`. The prices are still the same at every hour, with no long-context tier and no cache-write lane.

`kimi-k3.1-pro` and `deepseek-flash-fast`, the two private-deployment models that are not abliterated, keep their prices.

A request accepted before the change keeps the price captured when it was accepted. Historical charges are not recalculated.

## Backup deployment

The backup prices do not change: $4.00 / $0.40 / $7.00 for `GLM-5.3-Abliterated` and $1.20 / $0.15 / $2.40 for `deepseek-flash-Abliterated`. A request is billed at the backup price only when the standby deployment answers because the main one failed, which is rare; its usage-log entry is marked **Backup deployment**.

On `GLM-5.3-Abliterated` the main cache-read price, $0.45, is now above the backup one, $0.40. Input and output are still lower on the main deployment. `GLM-5.3-Flash-Abliterated` has no standby.

## What to do

Nothing changes in your requests. If you keep a budget or a cost estimate for these models, update it with the prices above. The [pricing pages](https://api.topxai.xyz/pricing/glm-5.3-abliterated) and `GET /api/pricing` show the current prices. A [blog post](https://api.topxai.xyz/blog/abliterated-models-prices-and-usage) sets the new prices beside the launch prices and shows how to call the models.

Because fine-tuning may affect safety alignment, the model may produce biased, offensive or locally unlawful content. Users bear full responsibility for compliance and legal consequences. This notice applies to `GLM-5.3-Abliterated`, `GLM-5.3-Flash-Abliterated` and `deepseek-flash-Abliterated`; the [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md) applies to every model. See the guides for the [GLM models](docs/glm-5-3-abliterated.md) and the [DeepSeek models](docs/deepseek-flash-abliterated.md).

## 2026-11-10 · Claude Fable 5.2 replaces Fable 5.1 at lower prices

Select `claude-fable-5-2` on the Claude shared or official route, or with an Auto-route key. The old `claude-fable-5-1` ID is retired: requests for it return HTTP 403 with the error code `permission_denied`, and it has no forwarding alias. Unrestricted keys can keep using the same key. If a key has an allowed-model list, edit that list to include the new ID.

Default prices in USD per million tokens, checked against [Anthropic's pricing page](https://platform.claude.com/docs/en/about-claude/pricing) on November 10, 2026:

| Category               | Shared (50%) | Official (90%) | Anthropic list |
| ---------------------- | ------------ | -------------- | -------------- |
| Input                  | $4           | $7.20          | $8             |
| Output                 | $20          | $36            | $40            |
| Cache read             | $0.10        | $0.18          | $0.20          |
| Cache write, 5 minutes | $5           | $9             | $10            |
| Cache write, 1 hour    | $8           | $14.40         | $16            |

All five rates are 20% below Fable 5.1 on both routes. The model supports a 1M-token context and up to 128K output tokens, with no long-context price premium. Accepted requests and historical charges keep their captured prices.

Adaptive thinking is always on and defaults to high effort. TopxAI removes the unsupported `temperature`, `top_p` and `top_k` on every protocol. On Chat Completions and Responses, it also keeps a legacy disabled-thinking request adaptive at the default effort and converts manual thinking budgets to effort; native Messages requests keep their `thinking` field as sent. Forced tool selection returns a 400 error without a charge; use automatic tool selection.

Anthropic lists changes that can break a client moving from Fable 5.1: edited history with replayed thinking blocks is rejected on every account, `computer_20251124` is replaced by `computer_toolset_20260801`, and the advisor tool accepts only Fable 5.2 or Mythos 5.2 as the advisor. See the [migration post](https://api.topxai.xyz/blog/claude-fable-5-2) and [Anthropic's migration guide](https://platform.claude.com/docs/en/models/fable-5-2/migration-guide).

## 2026-11-10 · Backup switching now happens at once

Text routes with a configured backup no longer wait 15 minutes before preferring it. By default, three consecutive upstream failures move new requests to the backup at once, and a single failure already starts a background check of the line.

While the primary is out, it is checked in the background and receives no customer requests. After two checks pass, one request at a time may try the primary; two successes at least 30 seconds apart return the line to primary. A line that fails again soon after recovering stays on the backup longer, because each switch rebuilds the prompt cache.

Streaming requests that hang before their first response now move on after two minutes instead of thirty. Where a line lists a backup price, each request still tries the primary first, so the backup price applies only to a request the primary could not answer.

See [the route guide](docs/create-an-api-key-and-choose-a-route.md) for the full behavior and limitations.

## 2026-11-09 · Automatic backup switching with a visible countdown

Text routes with a configured backup now start a fixed 15-minute observation period after three consecutive upstream failures. Eligible failed requests can retry the backup immediately; after the deadline, new requests prefer the backup until the primary recovers.

The console and model pages show the line state and countdown. Failures are tracked by model and protocol, so one model's failure does not disable its channel's other models. Invalid parameters, content refusals and client cancellations do not count.

Recovery uses real requests at controlled intervals, with a longer wait after another failure. Two primary successes at least 30 seconds apart restore primary preference. No new scheduled model probes are added, and idle routes generate no recovery requests. An existing scheduled check may also confirm recovery for the model and protocol it actually checked.

Requests already streaming keep their original connection. The existing retry and billing rules still apply; switching adds no separate fee. This policy covers Chat Completions, Messages and Responses, where a backup is configured; image and video tasks are unchanged.

See [the route guide](docs/create-an-api-key-and-choose-a-route.md) for the full behavior and limitations.

## 2026-11-08 · Two new models, and new prices on the GLM, DeepSeek and Kimi lines

The catalogue now has 16 built-in models on seven lines. Two models join, and three existing models change price and default reasoning. Model IDs, route IDs and the base URL stay the same. Every model on the GLM, Kimi and DeepSeek lines is served from a private deployment, not the provider's own API, at fixed prices that are the same at every hour, with no long-context tier and no cache-write lane on the main deployment.

## New models

- `GLM-5.3-Flash-Abliterated` on the GLM line (`z-official`): Z.ai's GLM-5.3-Flash with the refusal alignment removed, cheaper and faster than GLM-5.3-Abliterated. Text and images, a 1,048,576-token context and up to 131,072 output tokens, on Chat Completions and Responses (Messages through the conversion). $0.24 input, $0.08 cache read and $1.00 output per million tokens.
- `deepseek-flash-fast` on the DeepSeek line (`deepseek-official`): DeepSeek V4.1 Flash 1017, the current version, on standard weights. It is not abliterated and keeps the base model's refusal behaviour. Text and images, a 1,048,576-token context and up to 262,144 output tokens, on Chat Completions and Responses. $0.02 input, $0.004 cache read and $0.16 output per million tokens.

## New prices

USD per million tokens, input / cache read / output:

| Model                        | Now                   | Before                                         |
| ---------------------------- | --------------------- | ---------------------------------------------- |
| `GLM-5.3-Abliterated`        | $2.00 / $0.30 / $4.00 | $4.00 / $0.40 / $7.00                          |
| `deepseek-flash-Abliterated` | $0.28 / $0.07 / $1.00 | $1.20 / $0.15 / $2.40                          |
| `kimi-k3.1-pro`              | $0.50 / $0.30 / $5.00 | $2.40 / $0.24 / $12.00, plus $2.40 cache write |

Kimi's cache read rises from $0.24 to $0.30, and its main deployment has no cache-write lane: cache writes are no longer billed separately there. Kimi K3.1 Pro now runs on a private deployment instead of Moonshot's own API, and that deployment adds a system prompt of about 100 input tokens to each request, billed as input. Accepted requests and historical charges keep the prices captured when they were accepted.

`deepseek-flash-Abliterated` now writes at most 131,072 output tokens. A saved configuration that asks for more needs a lower cap.

## Backup deployment

`GLM-5.3-Abliterated`, `deepseek-flash-Abliterated` and `kimi-k3.1-pro` each run on two deployments, the second a costlier standby. If the main deployment fails before answering, a request may move to the standby automatically; this is rare, and that request is billed at the backup price, which equals the price before this change: $4.00 / $0.40 / $7.00 for GLM-5.3-Abliterated, $1.20 / $0.15 / $2.40 for deepseek-flash-Abliterated, and $2.40 / $0.24 / $12.00 plus $2.40 for five-minute cache writes for kimi-k3.1-pro (input / cache read / output per million tokens). Its usage-log entry is marked **Backup deployment** and shows those rates, and the price tables list them in a **Backup deployment** row. `GLM-5.3-Flash-Abliterated` and `deepseek-flash-fast` have no standby: if their deployment fails, the request fails and is not charged.

## Reasoning defaults

The default reasoning effort becomes `low` on `GLM-5.3-Abliterated` (was `max`), `deepseek-flash-Abliterated` (was `high`) and `kimi-k3.1-pro` (was `max`), as on the two new models. To keep the old depth, send `reasoning_effort`, or `reasoning.effort` on Responses. Any OpenAI value is accepted: `minimal` runs as `low`, `medium` as `high` and `xhigh` as `max`. Only the two DeepSeek models turn reasoning off with `none`; the GLM models and Kimi run it as `low`.

## Known limits

On all five models `n` is not supported (one choice is returned and billed once) and `logprobs` are not returned. `GLM-5.3-Flash-Abliterated`, `deepseek-flash-fast` and `kimi-k3.1-pro` read images only as base64 data URLs: an http(s) image URL is not fetched, the model answers that it cannot see the image, and the request is still billed. `deepseek-flash-fast` and `kimi-k3.1-pro` ignore `stop`, a `json_schema` response format (`json_object` works), `tool_choice` set to `"none"` or `"required"`, and `parallel_tool_calls: false`; a `tool_choice` that names one function works. The model guides list the details.

## Restricted keys

Keys limited to specific model IDs do not gain the new models automatically. Add `GLM-5.3-Flash-Abliterated` or `deepseek-flash-fast` to the key's **Model limits** to use them. Keys without model limits need no change.

Because fine-tuning may affect safety alignment, the model may produce biased, offensive or locally unlawful content. Users bear full responsibility for compliance and legal consequences. This notice applies to `GLM-5.3-Abliterated`, `GLM-5.3-Flash-Abliterated` and `deepseek-flash-Abliterated`; the [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md) applies to every model. See the guides for the [GLM models](docs/glm-5-3-abliterated.md), the [DeepSeek models](docs/deepseek-flash-abliterated.md) and [Kimi K3.1 Pro](docs/kimi-k3-1-pro.md).

## 2026-11-06 · API key errors now say what is wrong

Until now a request with no API key and one with a wrong key got the same message, `Invalid token`.

Now `/v1` says which it is: `You did not send an API key`, or `This API key is wrong or no longer valid`, each with the address to create or check a key. Both are still a `401`, so clients and SDKs handle them as before. Disabled, expired and used-up keys get the second message. The language follows `Accept-Language`.

With a wrong key, the hosted MCP servers now behave as they do with no key: they connect and list their tools, and a tool call answers HTTP 200 with `isError: true` and the same message. No model runs and nothing is charged.

If your code matches the text `Invalid token`, match the `401` status or the `authentication_error` code instead.

## 2026-11-06 · GPT Image 2.6 replaces GPT Image 2.5

The image route now serves `gpt-image-2.6-sunburst` and `gpt-image-2.6-flare`. They replace `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, which return HTTP 403 and are not kept as aliases. Update the `model` value in your requests. A key with an allowed-model list needs the new IDs added to that list.

The 1K and 2K prices do not change: $0.03 and $0.05 per image, for both models. A new 4K tier costs $0.20 per image.

Tiers now follow the longest edge instead of the pixel count: up to 1024 is 1K, up to 2048 is 2K, above that is 4K, up to 3840 per edge. Some sizes move up: 1280x720 was 1K and is now 2K, and 2560x1440 was 2K and is now 4K.

The final charge now follows the image delivered. This line can return another size than the one requested, and most images are currently about 1.5 megapixels, which is the 2K tier. A 4K request is not guaranteed a 4K image and pays the tier it receives; the difference from the amount held is returned.

GIF and SVG output are not available on this route yet. A request for either is refused and nothing is charged. PNG, JPEG and WebP work as before.

See the [image generation guide](docs/image-generation.md) and current prices for [Sunburst](https://api.topxai.xyz/pricing/gpt-image-2.6-sunburst) and [Flare](https://api.topxai.xyz/pricing/gpt-image-2.6-flare).

## 2026-11-06 · MCP servers now answer without a key and say where to get one

Until now a request to a hosted MCP server with no API key got a `401`. A client couldn't see the tools before it had a key, and the error didn't say where to get one.

Now a request with no key can connect. `initialize`, `ping` and `tools/list` answer normally. In `tools/list` the model input is free text, because there is no key to list models for.

Calling a tool still needs a key. Without one, `tools/call` answers HTTP 200 with `isError: true` and a message that says where to sign up and create a key. No model runs and nothing is charged.

A wrong key still gets a `401`. `/v1` still needs a key, and prices and call fees haven't changed.

## 2026-11-01 · Exact numbers in converted tool calls, and a few relay and console fixes

> Corrected on November 1, 2026: the stream item now says what each endpoint does with an unusual `[DONE]` line, and the list of cases that still round is complete.

A relay release on November 1 fixes how some requests are converted, plus two issues in the console. No model or price changed, and nothing needs to change on your side.

Conversion:

- On `/v1/messages`, the arguments of a tool call in a non-streamed answer from a GPT, Grok, Kimi, GLM or DeepSeek model keep their numbers exactly as the model wrote them. Integers above 2^53 and long decimals used to be rounded, so `9007199254740993` arrived as `9007199254740992`. This includes GPT-6.1 Sol and Terra, which answer through the Responses API. Streamed answers already passed the arguments through unchanged.
- On `/v1/chat/completions`, a `stop` list for a Claude model that holds a non-string item, such as `["END", 1]`, no longer fails with a 500. The string items are sent as stop sequences and the rest is ignored.
- A bare `[DONE]` line from an upstream, without `data:`, now ends the stream cleanly; `/v1/chat/completions` used to send a broken `data: ]` event first. A line that only starts with `[DONE]` no longer ends the stream: `/v1/messages` now delivers the rest of the answer, and `/v1/chat/completions` passes the line on unchanged.
- Still rounded: tool input in a non-streamed Claude answer on `/v1/chat/completions`; tool calls in the history of a `/v1/messages` request, whichever model it goes to; and tool calls in the history of a `/v1/chat/completions` request to a Claude model. If such a number must stay exact, send it as a string.

Console and website:

- Chart tooltips show key names and usernames as plain text. The chart library used to insert a tooltip title as HTML, so a name containing HTML tags was rendered as markup.
- axios and DOMPurify, which the website and console use, are updated to versions with no published security advisories.
- Signing out no longer shows "Session expired" next to "Signed out".

## 2026-10-30 · Answers no longer carry billing_usage, and Astra drops log probabilities on Responses

A relay release on October 30 fixes two things you could see in answers. No model or price changed.

When the endpoint you call and the protocol of the model's channel differ, the relay converts the answer: Chat Completions or Messages from GPT-6.1 Sol and Terra, which OpenAI serves through Responses; Messages from a Chat Completions channel such as Grok; Chat Completions or Responses from Claude. Those answers used to include `usage.billing_usage`, an internal object holding the channel's original token counts that TopxAI bills on. It no longer appears, in a whole answer or in a stream event. Billing still reads the same counts, so charges do not change. If your code read that object, use the usage fields your endpoint defines; they report the same usage in that endpoint's format.

`gpt-6-astra` on `/v1/responses` with `top_logprobs` was rejected by the upstream with a 400. TopxAI now removes `top_logprobs` and the `message.output_text.logprobs` item of `include` before forwarding, as it already does for `gpt-6.1-terra`, and the answer comes back without log probabilities. Other `include` items, the reasoning effort, `temperature`, `top_p` and the output cap are sent as before.

The four model IDs replaced earlier in October (`claude-sonnet-5`, `jev-1.13.0`, `kimi-k3` and `deepseek-flash`) keep returning HTTP 403. Nothing changes for callers: the relay now treats them like other retired IDs and removes them from channels and price tables at startup.

## 2026-10-30 · Charges follow the usage your answer shows

Some upstream gateways add their own `usage.billing_usage` object to answers they convert. From a second relay release on October 30, TopxAI ignores that object: a request is billed on the usage fields your endpoint returns, and an answer TopxAI converts itself is still billed on the channel's original token counts. The object is also removed before the answer reaches you, on endpoints TopxAI passes through unchanged as well. Prices did not change.

## 2026-10-30 · GPT-6.1 Terra joins the OpenAI routes

The OpenAI shared and official routes, and Auto route, now serve `gpt-6.1-terra` next to `gpt-6.1-sol` and `gpt-6-astra`. No model is retired. Route keys without a model restriction can call it with the same key; a key with an allowed-model list needs `gpt-6.1-terra` added to that list.

Default USD prices per million tokens, based on [OpenAI's model page](https://developers.openai.com/api/docs/models/gpt-6.1-terra), checked October 30, 2026:

| Category    | Shared (50%) | Official (90%) | OpenAI Standard |
| ----------- | ------------ | -------------- | --------------- |
| Input       | $0.50        | $0.90          | $1              |
| Output      | $2.50        | $4.50          | $5              |
| Cache read  | $0.025       | $0.045         | $0.05           |
| Cache write | $0.625       | $1.125         | $1.25           |

Above 272,000 input tokens, including cache tokens, the whole request uses the long-context tier: input and cache rates double, output rates multiply by 1.5. Cache writes are sold at OpenAI's default 30-minute retention.

The context window is 1,050,000 tokens, of which up to 922,000 can be input, with up to 128,000 output tokens. Input is text or images; output is text. Reasoning levels are `none`, `low`, `medium` (default), `high`, `xhigh` and `max`. Unlike Sol, Terra can turn reasoning off: `none`, and Anthropic-style disabled thinking, reach OpenAI as `none`, and only then are `temperature` and `top_p` forwarded. Terra returns no logprobs at any level: the upstream rejects `top_logprobs` and the logprobs `include`, so TopxAI removes them. Legacy `minimal` becomes `low`. Chat Completions and Anthropic-compatible requests use Responses upstream, because OpenAI serves this model's tool calls only there; the client's response format and tools are kept.

Fixed for every OpenAI model: a 12-hour `ttl` set on a single `prompt_cache_breakpoint` inside `input` was forwarded, so a write the provider prices at twice the default could be billed at the default cache-write price. It is now dropped, like the request-level `ttl` in `prompt_cache_options`, and the breakpoint keeps the default lifetime.

See the [launch post](https://api.topxai.xyz/blog/gpt-6-1-terra) and [current prices](https://api.topxai.xyz/pricing/gpt-6.1-terra).

## 2026-10-30 · MCP ask_model: room to reason, a reasoning_effort argument, and errors for empty replies

Two relay releases on October 30 change the `ask_model` tool of the TopxAI Models MCP server (`/mcp/models`). Prices and billing rules are unchanged. MCP clients read tool definitions when they connect, so reconnect the server or start a new session to see the new argument.

Reasoning:

- Every text model in the catalogue reasons before it answers, and the reasoning counts toward `max_output_tokens` without being returned. The default is now 8,192 tokens instead of 2,048, and the tool description asks for at least 4,096. With the old default a model could spend the whole budget thinking and write nothing.
- `ask_model` takes an optional `reasoning_effort`. Each model takes its own set, and `list_models` shows the efforts and the default of each one: `claude-opus-5-5`, for example, takes `low` through `max`, `GLM-5.3-Abliterated` takes `low`, `high` and `max`, and `deepseek-flash-Abliterated` can also turn reasoning off with `none`. The default applies when you leave the argument out. An effort the model does not take is refused before anything is reserved or charged.
- `max_cost_usd` is checked against the whole `max_output_tokens`, so with the new default the estimate covers 8,192 output tokens. For a tight budget, pass a smaller `max_output_tokens`. The charge still counts only the tokens the model writes.

Empty replies:

- When a model returns no text, `ask_model` now answers with `isError: true` and names the cause: the limit ran out while the model was still reasoning (raise `max_output_tokens` or lower `reasoning_effort`); the model declined, in which case the refusal is quoted and the same prompt sent again is likely to be declined and charged again; or the model stopped without writing anything.
- The provider still ran the request, so it is charged like the same API call plus the call fee, and `structuredContent` keeps the usage and the exact charge. Before this release such a reply came back as a success, with a text block that lacked its `text` member.

## 2026-10-30 · Usage tags from upstreams no longer change billing

Some upstream gateways tag the usage they return with `usage_semantic` and `usage_source`. A tag of `"anthropic"` says the input count leaves cached tokens out, so the cached part of an OpenAI-format answer would bill once as input and again as a cache read. TopxAI now ignores these tags in upstream answers and reads usage by the endpoint's own format: on Chat Completions and Responses, cached tokens are part of the input count and are billed once, at the cache-read price where the model has one. Production logs from the past 30 days show no request billed the other way, so this fix is preventive. Prices did not change.

## 2026-10-29 · Claude Opus 5.5 special offer: a low-price line that is often unavailable

**Read this first: the special-offer line is often unavailable, sometimes for long stretches, and its availability is not guaranteed.** On its first day the upstream stopped serving six minutes after the line opened and was still failing every request more than half an hour later. Expect that to happen again. While it is down, requests get HTTP 503 `overloaded_error` and are not charged.

`claude-opus-5-5` now has a separate, temporary route, **Special offer** (`claude-special`), at a much lower fixed price. USD per 1M tokens:

| Lane                | Special offer | Shared pool | Anthropic list price |
| ------------------- | ------------- | ----------- | -------------------- |
| Input               | $0.45         | $2.00       | $4.00                |
| Output              | $0.90         | $10.00      | $20.00               |
| Cache read          | $0.10         | $0.10       | $0.20                |
| Cache write (5 min) | $0.20         | $2.50       | $5.00                |
| Cache write (1 h)   | $0.30         | $4.00       | $8.00                |

- Only a key created on this line uses it. Choose **Special offer** under **Claude** when you create a key, or use **Create a key on this line** on the home-page card. Existing keys and **Auto route** keys never switch to it.
- It sells Opus 5.5 only; any other model on such a key gets HTTP 403 before anything is charged.
- There is no fallback. A failed request is not retried on another route, and keys on the line may stop working. Keep a key on the shared pool or the official line for work that has to go through.
- The line adds its own system prompt to every request. Those tokens are billed like your own, so check your usage log.
- We guarantee that requests are answered by the official Claude Opus 5.5 model. Speed, quality, feature support and an experience like the official API are not guaranteed.
- The offer is temporary and can end at short notice.

All terms, the extra-token measurements and Claude Code settings are on the [special-offer page](docs/claude-opus-5-5-special-offer.md).

## 2026-10-25 · DeepSeek V4 Pro retired; Abliterated models grouped together

`deepseek-v4-pro` has left the catalogue. New requests for it return HTTP 403 with the public error code `permission_denied`. It no longer appears in the model list or price table, while its [standalone model reference](https://api.topxai.xyz/pricing/deepseek-v4-pro) remains available, clearly marked as currently unavailable. The page keeps its historical overview and links to other models; it does not offer a current price or API access. No alias forwards requests to another model.

Past usage records and captured charges remain intact. If a key permits only this model, edit its allowed models before choosing another available model; its permissions are not expanded automatically.

`GLM-5.3-Abliterated` and `deepseek-flash-Abliterated` now appear together under **Abliterated**. Both are private deployments. Their model IDs, routes, prices and capabilities are unchanged: GLM remains on `z-official`, and Flash remains on `deepseek-official`.

## 2026-10-24 · deepseek-flash-Abliterated replaces the old Flash model

Update, 2026-10-25: [deepseek-v4-pro](https://api.topxai.xyz/pricing/deepseek-v4-pro) is retired. New requests for that ID return HTTP 403 `permission_denied`; the launch details below are historical.

`deepseek-flash-Abliterated` replaces `deepseek-flash` on the existing `deepseek-official` route. It uses a private deployment, accepts text and images, has a 1,048,576-token context window and supports up to 262,144 output tokens. Chat Completions, stateless Responses and the Messages bridge are supported.

Default prices per million tokens are $1.20 input, $0.15 cache read and $2.40 output, with no peak/off-peak tier or long-context premium. `deepseek-v4-pro` retains its official deployment and 80%-of-list peak/off-peak prices. Accepted requests and historical charges retain their captured prices.

Reasoning effort accepts `none`, `low`, `high` and `max`, with `high` as the default. The old `deepseek-flash` ID returns HTTP 403 and has no alias. Update saved model IDs, output limits and the allowed-model lists of restricted keys. Unrestricted keys and the base URL can stay the same.

Because fine-tuning may affect safety alignment, the model may produce biased, offensive or locally unlawful content. Users bear full responsibility for compliance and legal consequences. The [Acceptable Use Policy](docs/acceptable-use-and-abuse-reports.md) applies. See the [migration post](https://api.topxai.xyz/blog/deepseek-flash-abliterated) for the client changes.

## 2026-10-24 · Kimi K3.1 Pro replaces Kimi K3

The `kimi-official` route now serves `kimi-k3.1-pro`. Replace `kimi-k3` in client settings; the retired ID returns HTTP 403 without a forwarding alias. Keys restricted to specific models need the new ID added explicitly. Unrestricted route keys and the base URL are unchanged.

Default prices per million tokens remain $2.40 input, $0.24 cache read, $2.40 default 5-minute cache write and $12 output. The new [official reference](https://platform.kimi.ai/docs/pricing/chat), checked October 24, 2026, is $2 / $0.20 / $2 / $10 in the same order. TopxAI is therefore 120% of that reference, or 20% higher. No long-context tier is added. Administrator overrides, deliberate deletions and historical charges are preserved.

The context window is 1,048,576 tokens. TopxAI keeps its published output limit at 131,072 tokens to leave room for the prompt. Thinking stays enabled; use `reasoning_effort: "low"`, `"high"` or `"max"` (default). See the [migration guide](https://api.topxai.xyz/blog/kimi-k3-1-pro) and [request example](docs/kimi-k3-1-pro.md).

## 2026-10-23 · Claude Sonnet 5.5 cache reads at 50% and 90% of list

Anthropic prices Claude Sonnet 5.5 cache reads at 0.05x the input price, $0.10 per million tokens, which is half of Sonnet 5's rate. When Sonnet 5.5 replaced Sonnet 5 on October 2, TopxAI's price table kept Sonnet 5's $0.20 as the list price, so cache reads cost $0.10 on the shared route and $0.18 on the official route instead of 50% and 90% of list. The table now matches Anthropic. Input, output and cache-write prices do not change, and requests accepted before the change settle at the price they were quoted.

Claude Sonnet 5.5 cache read, USD per million tokens:

| Route    | Until October 23 | Now   | Share of the $0.10 list price |
| -------- | ---------------- | ----- | ----------------------------- |
| Shared   | $0.10            | $0.05 | 50%                           |
| Official | $0.18            | $0.09 | 90%                           |

Rates follow Anthropic's [pricing page](https://platform.claude.com/docs/en/about-claude/pricing) and [Sonnet 5.5 model page](https://platform.claude.com/docs/en/models/sonnet-5-5/overview), checked October 23, 2026. Opus 5.5 and Fable 5.1 cache reads were already at 50% and 90% of their list prices. The [model page](https://api.topxai.xyz/pricing/claude-sonnet-5-5) lists every lane, and the [usage log](docs/reading-your-usage-log.md) shows cache-read tokens separately from other input.

## 2026-10-23 · Images in tool results, fairer image and cache billing, and a round of relay fixes

> October 24, 2026 update: `kimi-k3` has been replaced by [Kimi K3.1 Pro](https://api.topxai.xyz/blog/kimi-k3-1-pro). Its default TopxAI token prices are unchanged and now equal 120% of the new model’s official reference. Update the model ID and any restricted key allowlist; the old ID returns HTTP 403. The original release record below is preserved.

Two relay releases on October 23 change how some requests are converted and billed. No model or price changed, and nothing needs to change on your side. The [blog post](https://api.topxai.xyz/blog/relay-fixes-october-2026) explains the larger items.

Requests that used to fail:

- On `/v1/messages`, an image inside a `tool_result` (a screenshot, an image file Claude Code read) no longer fails with a 400 on Kimi, DeepSeek, GLM and Grok. Its text stays in the tool message and the image moves to the user message that follows. A document inside a `tool_result` is still a 400 on those models.
- GLM-5.3-Abliterated now gets a note in place of each image or document on `/v1/messages` too, as it already did on `/v1/chat/completions`.
- Two consecutive assistant messages with tool calls no longer lose the first message's calls when sent to Claude, which Claude answered with a 400.
- Responses input that ends with the model's own answer (a client retrying a stream) is no longer sent to Claude as a prefill, which Claude 5.x rejects.
- A Responses tool output made of content parts (text and images) reaches Claude as text and image blocks.
- Kimi K3 messages that declare tools mid-conversation keep their `tools`.
- Per-message `output_config` and `safeguards` reach Claude on `/v1/messages`, and every `anthropic-beta` header line is forwarded, not just the first.

Billing:

- A Claude stream whose prompt came entirely from the cache no longer gets an estimate of the prompt added when it ends early.
- Images are counted by what came back: an entry with only `revised_prompt` is not billed, and one image sent as two entries is billed once. An answer with no image at all is an error and nothing is charged.
- The cache TTL in `prompt_cache_options` is not forwarded to OpenAI or Kimi, so every cache write is the default kind at the listed cache-write price.
- A Responses stream that fails after you received output is settled on the usage the failure event reports, when it reports output.

Streams and limits:

- Reasoning items in converted Responses streams always carry `summary`, and answer text that arrives in the same chunk as reasoning is no longer dropped on `/v1/messages`.
- A slow connection no longer loses a large image event halfway: each stream gets time in proportion to what it has been sent.
- `gpt-6.1-sol` keeps the order of your JSON Schema properties on Chat Completions.
- Long Claude Code sessions on Kimi, DeepSeek, GLM and Grok convert much faster: a 400-turn conversation went from about one second to 21 ms.
- A request body over the size limit answers 413 instead of 400.

Security:

- `/api/usage/token/` and `/api/log/token` now apply the key's IP allow list, as `/v1` does.
- The relay runs on Go 1.26.10, with the standard library's TLS, certificate and HTTP fixes since 1.26.6, a redirect from https to plain http no longer carries credentials, and a redirect to another host no longer carries the provider key header.

## 2026-10-16 · Jev 1.14 replaces Jev 1.13, with images and Box questions

`jev-1.14.0` is now the Jev model on `POST /v1/systemone`. The price is unchanged: $0.04494 per 1M input tokens, 107% of TypeSafe's list price of $0.042 checked on [its models page](https://docs.typesafe.ai/models) on October 16, 2026, and output stays free. The old `jev-1.13.0` ID is retired without a forwarding alias; a request for it gets a 403. `jev-latest` and `jev-preview` keep working and are answered by `jev-1.14.0`, so every response now reports `"model": "jev-1.14.0"`. If you tuned thresholds on 1.13, check them again. Unrestricted keys keep working; if a key has an allowed-model list that names `jev-1.13.0`, add `jev-1.14.0` to it, which also covers `jev-latest` and `jev-preview`.

Questions can now look at images. List each PNG or JPEG once in a top-level `assets` map, base64-encoded or as a file part of a `multipart/form-data` request, and write its reference string in the `state`, an instruction or a criterion. The new `box` question type returns where a target is in an image as four edges (`top`, `bottom`, `left`, `right`, fractions of the image) with a confidence. The latest TypeSafe SDKs (Python 0.7.5, JavaScript 0.7.0) upload images as multipart and compress request bodies with zstd; both work against TopxAI's base URL.

TypeSafe labels images and Box experimental, and its API requires the `TypeSafe-Danger-Zone-Images: true` header for them. TopxAI adds the header whenever a request carries an image or a Box question. Image tokens are billed as input tokens at the same price and are included in `usage.input_tokens`: in our October 16 measurements an image cost ceil(width / 28) × ceil(height / 28) × 2 tokens per use, so 1,276 tokens for an 800 × 600 photo.

A System One request may now be up to 32 MiB, with `state` and `questions` together still at most 1 MiB. When TypeSafe rejects a request with a 400 or 413 (for example an image with a side under 280 pixels, which TypeSafe rejects although its docs say 256), its message reaches you as written and nothing is charged, the same as its 422 detail before. The [Jev documentation](docs/jev-typesafe-system-one.md) covers limits, multipart uploads and Box, and the [launch post](https://api.topxai.xyz/blog/jev-1-14-images-and-box) has our measurements of Box accuracy and image token counts.

## 2026-10-02 · Claude Sonnet 5.5 replaces Sonnet 5 at the same prices

Select `claude-sonnet-5-5` on the Claude shared or official route, or with an Auto-route key. The old `claude-sonnet-5` ID is retired and has no forwarding alias. Unrestricted keys can keep using the same key; if a key has an allowed-model list, edit that list to include the new ID.

Default prices in USD per million tokens, checked against [Anthropic's Sonnet 5.5 model page](https://platform.claude.com/docs/en/models/sonnet-5-5/overview) on October 2, 2026:

| Category               | Shared (50%) | Official (90%) | Anthropic list |
| ---------------------- | ------------ | -------------- | -------------- |
| Input                  | $1           | $1.80          | $2             |
| Output                 | $5           | $9             | $10            |
| Cache read             | $0.10        | $0.18          | $0.20          |
| Cache write, 5 minutes | $1.25        | $2.25          | $2.50          |
| Cache write, 1 hour    | $2           | $3.60          | $4             |

All five rates remain unchanged from Sonnet 5. (Correction, October 23, 2026: Anthropic lists Sonnet 5.5 cache reads at $0.10, not $0.20, so the cache-read prices above were twice the 50% and 90% shown; they are now $0.05 and $0.09, see [the correction](https://api.topxai.xyz/changelog#claude-sonnet-5-5-cache-read-price).) The model supports a 1M-token context and up to 128K output tokens, with no long-context price premium. Accepted requests and historical charges keep their captured prices.

Adaptive thinking defaults to high effort. TopxAI maps legacy disabled-thinking and OpenAI `none` requests to `between_tools` at low effort, and converts manual thinking budgets to effort. Unsupported sampling parameters are removed. Forced tool selection returns a 400 error without a charge; use automatic tool selection. Native thinking signatures and tool-result conversations are preserved.

See the [migration post](https://api.topxai.xyz/blog/claude-sonnet-5-5) for supported settings, and the [Claude Code guide](docs/use-topxai-with-claude-code.md) for the model variables to update. Provider-native computer-use clients need Anthropic's new toolset format, described in its [migration guide](https://platform.claude.com/docs/en/models/sonnet-5-5/migration-guide).

During the October 2 supplier checks, some `between_tools` requests returned 502, including `medium` on both routes and OpenAI `none` on the official route. Adaptive mode with explicit `low` effort passed on both routes: use `thinking: {"type":"adaptive"}` with `output_config: {"effort":"low"}` for Messages, or `reasoning_effort: "low"` for Chat Completions, when it fits your task. Adaptive mode can still think before answering, and those tokens are billed as output. TopxAI preserves the requested mode rather than silently substituting another one.

## 2026-09-30 · GPT-6.1 Sol replaces GPT-6 Sol

The OpenAI shared and official routes move to `gpt-6.1-sol`. Update the model ID in your client: `gpt-6-sol` is retired, including its reasoning suffixes, with no forwarding alias. For keys restricted to specific models, update the allowed-model list too. Unrestricted keys and route keys without a model restriction keep working with the same key.

Default USD prices per million tokens, based on [OpenAI's model page](https://developers.openai.com/api/docs/models/gpt-6.1-sol), checked September 30, 2026:

| Category    | Shared (50%) | Official (90%) | OpenAI Standard |
| ----------- | ------------ | -------------- | --------------- |
| Input       | $1           | $1.80          | $2              |
| Output      | $5           | $9             | $10             |
| Cache read  | $0.05        | $0.09          | $0.10           |
| Cache write | $1.25        | $2.25          | $2.50           |

Cache reads cost half as much as on GPT-6 Sol; the other standard rates are unchanged. Above 272,000 input tokens, including cache tokens, the whole request uses the long-context tier: input and cache rates double, output rates multiply by 1.5. Existing administrator route-price overrides are preserved; accepted requests and historical charges retain their captured prices.

The context window remains 1,050,000 tokens, with up to 128,000 output tokens. Reasoning levels are `low`, `medium` (default), `high`, `xhigh` and `max`. Reasoning cannot be disabled; legacy `none` and `minimal` are normalized to `low`. Chat Completions and Anthropic-compatible requests use Responses upstream, preserving the client's response format and tools.

The [Codex installer](docs/use-topxai-with-codex-cli.md) uses the new model by default. See the [upgrade guide](https://api.topxai.xyz/blog/gpt-6-1-sol) and [current prices](https://api.topxai.xyz/pricing/gpt-6.1-sol).

## 2026-09-27 · GLM-5.3-Abliterated publishes its reasoning modes and 1M-token context

[GLM-5.3-Abliterated](docs/glm-5-3-abliterated.md) runs on a deployment with a 1,000,000-token context and three reasoning modes. `/api/pricing` now publishes both: `context_window` 1000000, `max_output` 131072, and the reasoning efforts `low`, `high` and `max`, with `max` as the default. TopxAI Desktop reads the feed, so it now offers the effort picker for this model and plans for the full window. Until now its requests always ran at max and it treated the model as a 128K-token window.

Fixed: switching reasoning the way Z.ai's own API does, with `"thinking": {"type": "disabled"}` or `{"type": "enabled"}`, failed with a 400, because this deployment rejects the object. The relay now turns `disabled` into `reasoning_effort: "none"`, which runs as low with the reasoning text left out, and drops `enabled`. The boolean form `"thinking": false` is accepted as well; on every model it used to fail with a JSON error, and other lines now receive it as the object form.

Prices do not change. The model page explains where the reasoning text appears and how its tokens are billed.

## 2026-09-24 · Claude Fable 5 is retired; use Fable 5.1

`claude-fable-5` has left the catalogue. New requests for it are refused with HTTP 403 and the error code `model_not_offered`, and it no longer appears in `/v1/models` or the price table. Switch to `claude-fable-5-1`; it is not selected automatically.

Fable 5.1 costs the same per input and output token on both Claude routes ($5 / $25 shared, $9 / $45 official, USD per million tokens), and its cache reads are cheaper: $0.125 shared and $0.225 official, against $0.50 and $0.90 for Fable 5. Cache writes are unchanged.

Past requests to Fable 5 keep their usage-log rows and the prices they were charged. The catalogue now holds 14 models on 7 lines.

## 2026-09-24 · Old model IDs claude-opus-5, gpt-5.6-sol and grok-4.6 are retired

`claude-opus-5`, `gpt-5.6-sol` and `grok-4.6` stopped working on September 24. Until now each of them forwarded to its upgraded model. Requests for them are now refused with HTTP 403 and the error code `model_not_offered`, and they no longer appear in `/v1/models` or the price table.

Switch to the new IDs: `claude-opus-5-5`, `gpt-6-sol` and `grok-4.7`. Their prices are in the upgrade notes for [Opus 5.5](https://api.topxai.xyz/changelog#claude-opus-5-5), [GPT-6 Sol](https://api.topxai.xyz/changelog#gpt-6-sol) and [Grok 4.7](https://api.topxai.xyz/changelog#grok-4-7); this change does not touch them.

An API key whose model limits name only an old ID can no longer reach the new model. Edit the key's model limits and select the new ID.

Past requests made with the old IDs keep their usage-log rows and the prices they were charged.

## 2026-09-23 · Claude Opus 5.5 replaces Opus 5 with lower token prices

Select `claude-opus-5-5` on the shared or official Claude route. Existing calls to `claude-opus-5`, including reasoning-effort suffixes, use Opus 5.5 at the new prices. Existing API keys restricted to Opus 5 can use the new model.

Prices in USD per million tokens, based on [Anthropic's published standard prices](https://platform.claude.com/docs/en/about-claude/pricing), verified September 23, 2026:

| Category               | Shared (50%) | Official (90%) | Anthropic list |
| ---------------------- | ------------ | -------------- | -------------- |
| Input                  | $2           | $3.60          | $4             |
| Output                 | $10          | $18            | $20            |
| Cache read             | $0.10        | $0.18          | $0.20          |
| Cache write, 5 minutes | $2.50        | $4.50          | $5             |
| Cache write, 1 hour    | $4           | $7.20          | $8             |

Opus 5.5 supports a 1M-token context and up to 128K output tokens. Adaptive thinking is always enabled; the default effort is medium. Requests that disable thinking are translated to low effort. Other models and their prices are unchanged. Requests already accepted and historical usage retain their captured prices.

Manual thinking budgets are converted to effort levels. Opus 5.5 does not support forced tool selection (`any`/`tool`, or OpenAI `required`/named functions); these requests return an error without a charge. Use automatic tool selection for supported tool conversations. Provider-native computer-use clients must adopt Anthropic's new toolset format; ordinary custom tools are unchanged.

## 2026-09-23 · GPT-6 Sol is available at half the OpenAI Standard price

Use `gpt-6-sol` on the shared or official OpenAI route. Calls to `gpt-5.6-sol`, including reasoning suffixes, now use GPT-6 Sol at the new prices. Keys restricted to the previous model also allow GPT-6 Sol.

USD per million tokens, based on [OpenAI's Standard prices](https://developers.openai.com/api/docs/models/gpt-6-sol), checked September 23, 2026:

| Category    | Shared (50%) | Official (90%) | OpenAI Standard |
| ----------- | ------------ | -------------- | --------------- |
| Input       | $1           | $1.80          | $2              |
| Output      | $5           | $9             | $10             |
| Cache read  | $0.10        | $0.18          | $0.20           |
| Cache write | $1.25        | $2.25          | $2.50           |

These rates apply up to 272K input tokens. Above that, the whole request bills at the long-context rates, as on OpenAI: input and cache rates double and output rises by half (input, output, cache read and cache write are $2, $7.50, $0.20 and $2.50 on shared, $3.60, $13.50, $0.36 and $4.50 on official). An earlier version of this note said the prices stayed fixed at every context length; that was wrong, see [Long-context prices for GPT-6 Sol and Grok 4.7](https://api.topxai.xyz/changelog#long-context-prices-for-gpt-6-sol-and-grok-4-7). Cache writes and reads are separate token categories, not additional fees on top of uncached input. Other models retain their current prices, and accepted requests and historical usage retain their captured prices.

GPT-6 Sol supports text and image input, a 1.05M-token context window, up to 922K input tokens and 128K output tokens. Reasoning levels are `none`, `low`, `medium` (default), `high`, `xhigh` and `max`; legacy `minimal` maps to `low`.

Use the Responses API for reasoning and tools. TopxAI also accepts Chat Completions and Anthropic-compatible clients: reasoning-enabled Chat requests use the existing Responses conversion, preserving the client response format and streaming. Chat requests with `reasoning_effort: none` can use native Chat tool calling. Sampling parameters unsupported during reasoning are removed before forwarding.

The current upstreams support implicit prompt caching. Explicit `prompt_cache_breakpoint` requests are currently rejected by both suppliers; leave cache selection implicit. The cache-write rate applies only to write tokens actually reported by the upstream. Cache misses are not treated as cache writes.

## 2026-09-23 · Grok 4.7 is available at half the xAI Standard price

Use `grok-4.7` on either Grok route. Calls to `grok-4.6`, including explicit reasoning modifiers, now select Grok 4.7. Existing keys restricted to Grok 4.6 continue to work with the upgraded model.

USD per million tokens, compared with [xAI Standard prices](https://docs.x.ai/developers/models/grok-4.7) below 200K input tokens, verified September 23, 2026:

| Category   | Shared (50%) | Official (90%) | xAI Standard |
| ---------- | ------------ | -------------- | ------------ |
| Input      | $1           | $1.80          | $2           |
| Output     | $3           | $5.40          | $6           |
| Cache read | $0.25        | $0.45          | $0.50        |

These rates apply to prompts under 200K tokens. From 200K, the whole request bills at the long-context rates, twice every rate above, as on xAI: input, output and cache read are $2, $6 and $0.50 on shared, $3.60, $10.80 and $0.90 on official. An earlier version of this note said the prices stayed fixed across the context window; that was wrong, see [Long-context prices for GPT-6 Sol and Grok 4.7](https://api.topxai.xyz/changelog#long-context-prices-for-gpt-6-sol-and-grok-4-7). Cached input is charged at the cache-read rate instead of the regular input rate. Cache misses use the regular input rate; there is no separate cache-write premium. Reasoning tokens use the output rate. Existing administrator overrides and historical charges are preserved.

Grok 4.7 supports text and image input, a 500K-token context window, function calling and structured outputs. Reasoning is always enabled: choose `low`, `medium`, `high` (default) or `xhigh`.

Chat Completions and Responses both support streaming and tool use. When continuing a Responses conversation, pass all returned output items into the next input, including reasoning items and their `encrypted_content`. The configured upstreams currently return `grok-4.7-build` as their response model identifier for requests to `grok-4.7`; the offered model and captured TopxAI billing model remain `grok-4.7`.

## 2026-09-23 · Long-context prices for GPT-6 Sol and Grok 4.7

The GPT-6 Sol and Grok 4.7 upgrades on September 23 dropped the long-context tier that GPT-5.6 Sol and Grok 4.6 carried, so long prompts were billed at the standard rates. The tier is back. Once the input context of a request (prompt plus cached tokens) crosses the threshold, every token in that request bills at the long-context rate, as on OpenAI and xAI. Requests below the threshold cost the same as before, and requests accepted before the change settle at the price they were quoted.

GPT-6 Sol, input above 272K tokens (from 272,001), USD per million tokens:

| Category    | Shared (50%) | Official (90%) | OpenAI Standard |
| ----------- | ------------ | -------------- | --------------- |
| Input       | $2           | $3.60          | $4              |
| Output      | $7.50        | $13.50         | $15             |
| Cache read  | $0.20        | $0.36          | $0.40           |
| Cache write | $2.50        | $4.50          | $5              |

Grok 4.7, prompt of 200K tokens or more, USD per million tokens:

| Category   | Shared (50%) | Official (90%) | xAI Standard |
| ---------- | ------------ | -------------- | ------------ |
| Input      | $2           | $3.60          | $4           |
| Output     | $6           | $10.80         | $12          |
| Cache read | $0.50        | $0.90          | $1           |

Rates follow the [GPT-6 Sol](https://developers.openai.com/api/docs/models/gpt-6-sol) and [Grok 4.7](https://docs.x.ai/developers/models/grok-4.7) model pages, checked September 23, 2026. The price table on each model page lists both tiers, and the usage log shows which tier a request settled at.

## 2026-09-22 · Codex CLI downloads and a one-command installer

> **Update — September 30, 2026:** The [downloads page](https://api.topxai.xyz/downloads) now provides the TopxAI desktop app. For current Codex CLI downloads, installation scripts and manual configuration, see the [Codex CLI guide](docs/use-topxai-with-codex-cli.md). The announcement below is retained as a historical record.

Codex CLI users who cannot reach GitHub or npm from their network no longer have to.

## Downloads

The new [Downloads](https://api.topxai.xyz/downloads) page, linked from the top bar, lists the Codex CLI packages for macOS (Apple silicon and Intel), Windows (x64 and ARM64) and Linux (x64 and ARM64). Every file is the official npm package for that system, served unchanged by the mirror run by Alibaba Cloud (registry.npmmirror.com), and shown with the integrity value npm records for it; the row for your own computer is flagged. The current release is open, older ones are folded underneath.

## One command

The page also carries the installer. On macOS and Linux:

```bash
curl -fsSL https://api.topxai.xyz/install/codex.sh | sh -s -- --key sk-...
```

On Windows:

```powershell
$env:TOPXAI_API_KEY = "sk-..."; irm https://api.topxai.xyz/install/codex.ps1 | iex
```

It downloads the current package for your system through the mirror, verifies its integrity, puts `codex` on your PATH, adds TopxAI as the model provider in `~/.codex/config.toml` with `gpt-5.6-sol` as the default model, stores the key and checks that the key can list models. Signed in, the page fills the command with one of your own keys. Running it again updates Codex and keeps the configuration.

## The guide

The [Codex CLI page](docs/use-topxai-with-codex-cli.md) in the docs now covers the whole path: where to get Codex, what the installer changes, the same setup by hand, models, updating and the usual failures.

## 2026-09-22 · DeepSeek V4.1 Flash and V4 Pro join the catalogue, with off-peak and peak hours

Update, 2026-10-25: [deepseek-v4-pro](https://api.topxai.xyz/pricing/deepseek-v4-pro) is retired. New requests for that ID return HTTP 403 `permission_denied`; the launch details below are historical.

October 24, 2026 update: `deepseek-flash` has been replaced by the private deployment [deepseek-flash-Abliterated](https://api.topxai.xyz/blog/deepseek-flash-abliterated), with a new ID, fixed prices and a 262,144-token output limit. The original launch details below describe the retired model; DeepSeek V4 Pro retains its official peak/off-peak pricing.

A seventh line joins the catalogue.

## Two DeepSeek models

`deepseek-flash` (DeepSeek-V4.1-Flash, 1M-token context, up to 384K output tokens, text and images in) and `deepseek-v4-pro` (DeepSeek-V4-Pro-0813) run on the `deepseek-official` line through Chat Completions. Both are priced at 80% of the DeepSeek list price.

## Off-peak and peak hours

DeepSeek publishes two tariffs. Peak hours are 01:00-04:00 and 06:00-10:00 UTC, Monday to Friday, except Chinese public holidays; every other hour, weekends and public holidays are off-peak at half the peak rate. TopxAI applies the same calendar:

| Model             | Off-peak input / cache read / output | Peak input / cache read / output |
| ----------------- | ------------------------------------ | -------------------------------- |
| `deepseek-flash`  | $0.12 / $0.0024 / $0.48              | $0.24 / $0.0048 / $0.96          |
| `deepseek-v4-pro` | $0.528 / $0.0176 / $1.584            | $1.056 / $0.0352 / $3.168        |

The tier is decided when the relay accepts a request and frozen with its price, so a long stream that crosses the boundary keeps the tier it was quoted. Every usage-log row for these models carries an "Off-peak" or "Peak hours" chip, the billing details name the lanes that were charged, the models table shows both tariffs, and the Studio toolbar says which tier is in force before you send. The hosted MCP `list_models` tool reports the current tier and both tariffs.

## 2026-09-18 · Auto-route keys, the blog, three more languages and the help messenger

One key can now cover the whole catalogue. When you create a key, pick **Auto route**: each request goes to the lowest-priced route that serves its model, shared pool before official line, and a single-line model (GLM, Kimi, Jev) lands on its line. The usage log records the route actually used. Per-route keys remain for pinning a line.

Also new:

- The keys page lists the base URL `https://api.topxai.xyz/v1` and every endpoint it serves.
- A blog at `/blog`; the first article is the Jev setup guide. A model covered by an article gets an **Introduction** link on the price table.
- The interface is available in Japanese, Russian and Spanish, next to English and Chinese.
- The **Support** link in the footer and the help button at the bottom right open a messenger shared with the main site, so a conversation continues on either site. Email still works: support@topxai.xyz.
- An Acceptable Use Policy at `/acceptable-use-policy` in all five languages.

## 2026-09-18 · Card payments through the main site, and gift cards

**Card / local payment** in the wallet now settles through the main site. Under **Add credit**, choose the card option, enter an amount between $10 and $10,000 and press **Continue to secure checkout**. You land on the main site's payment page (Waffo); once the main site confirms the payment, your balance is credited. If the confirmation is slow, **Check payment** on the order asks for the latest status. Crypto top-ups with USDT or USDC are unchanged.

The wallet also sells gift cards. Under **Gift cards**, **Buy a gift card** issues a one-time redemption code for the amount you paid instead of adding credit to your own balance. The code appears in the order details and under **My gift cards**; any account can redeem it once under **Redeem a code**. Credit codes can also be listed for sale on the main site.

Usage log rows for images and video now itemize the per-image or per-second charge.

## 2026-09-18 · GLM-5.3-Abliterated, Kimi K3 and Jev join the catalogue

> October 24, 2026 update: `kimi-k3` has been replaced by [Kimi K3.1 Pro](https://api.topxai.xyz/blog/kimi-k3-1-pro). Its default TopxAI token prices are unchanged and now equal 120% of the new model’s official reference. Update the model ID and any restricted key allowlist; the old ID returns HTTP 403. The original release record below is preserved.

Three lines join Claude, OpenAI and Grok.

## GLM-5.3-Abliterated

A fine-tuned GLM 5.3 with its refusal alignment removed, served from a private deployment rather than the vendor API. Text only, priced above the Z.ai list price: $4 per 1M input tokens, $7 per 1M output. Fixed: an image, audio or file part sent to this model is replaced with a short note and the text is forwarded, instead of the request failing with a 400.

## Kimi K3

`kimi-k3` by Moonshot AI runs on one official line at 80% of list price: $2.40 input and $12 output per 1M tokens, with a 1M-token context.

## Jev

`jev-1.13.0` (aliases `jev-latest` and `jev-preview`) is TypeSafe's System One model. It answers typed questions about a state with probabilities instead of generating text, through `POST /v1/systemone`. $0.04494 per 1M input tokens, 107% of TypeSafe's list price; output is free. A key on the TypeSafe route shows a one-command setup under the key:

```bash
curl -fsSL https://api.topxai.xyz/install/typesafe.sh | sh -s -- --key sk-xxxx
```

## 2026-09-18 · Image and video generation, long-context tiers

## Images

`gpt-image-2.5-sunburst` and `gpt-image-2.5-flare` replace `gpt-image-2` on the image route, through `/v1/images/generations` and `/v1/images/edits`. Billing is per picture by size: $0.03 up to 1024x1024 (1K) and $0.05 up to 2048x2048 (2K). An omitted or `auto` size is pinned to 1024x1024 before the request is priced.

## Video

`grok-imagine-video-1.5` on the Grok official line: `POST /v1/videos/generations`, 1 to 15 seconds (default 8), billed per second by resolution: $0.05 at 480p, $0.10 at 720p, $0.20 at 1080p. Poll `GET /v1/videos/{request_id}`. A failed or expired job is refunded in full, a shorter clip pro rata.

## Long context

`gpt-6-astra`, `gpt-5.6-sol` and `grok-4.6` now carry the providers' long-context tier: above 272K input tokens for OpenAI, from 200K for xAI, the whole request settles at the higher lanes. Claude, GLM and Kimi have no tier. The price table and the usage log show the tier and the per-unit charges.

## 2026-09-12 · Credit codes, shared sign-in with the main site and the regional notice

- Credit codes: the wallet has a **Redeem a code** section. Enter a code and press **Redeem credit**; each code adds its USD value to your balance once, and a used code cannot be redeemed by another account. Codes are issued by TopxAI, and the entry is rate-limited per account and IP.
- Shared sign-in: the console uses the same sign-in as the main site. On load, the console checks for a session that is already active on the main site and signs you in with it. The bridge does not touch your balance, keys or language.
- Regional notice: on first visit the site shows a **Service availability** dialog: TopxAI does not provide any services to users located in mainland China. The privacy policy and the user agreement carry the same sentence.
- The usage log now lists deposits and redemptions as their own rows, and each consumption row shows the selling price that was frozen for that request.

## 2026-09-11 · TopxAI is live: Claude, OpenAI and Grok through one endpoint

TopxAI is live. It relays Claude, OpenAI and Grok models through one OpenAI- and Anthropic-compatible endpoint. Set the base URL to `https://api.topxai.xyz/v1` and use your TopxAI key.

- Models: `claude-fable-5-1`, `claude-fable-5`, `claude-sonnet-5-5`, `claude-opus-5`, `gpt-6-astra`, `gpt-5.6-sol`, `gpt-image-2` and `grok-4.6`.
- Two routes per vendor: the shared pool at 50% of list price and the official line at 90%. Both reach the vendor's own models and differ only in routing and price. You pick the route when you create a key; `gpt-image-2` has its own image route.
- Fixed USD prices per million tokens, charged from a prepaid balance. Every request writes a usage-log row with model, route and charge.
- Zero retention: prompts, completions and files pass through in memory and are never written to disk. Logs hold token counts, model names, routes and identifiers.
- Upstream errors are masked into a fixed set of public error codes, each with a request id.
- Public pages are crawlable, with sitemap and robots.txt.
