# TopxAI — one API for the TopxAI models: text, images, video and decisions

[TopxAI](https://api.topxai.xyz?utm_source=github&utm_medium=readme&utm_campaign=topxai-docs) is a model API service with its own model family, the TopxAI models: text (`topx-pip`, `topx-arc`, `topx-orb`, `topx-cub` and three Cyber models), images (`topx-image-fast`, `topx-image`), video (`topx-video`) and typed decisions (`topx-decision`). They are served through OpenAI- and Anthropic-compatible endpoints at fixed USD prices, on prepaid credit, and nothing you send is stored.

This repository indexes the public documentation: each page under [docs/](docs/) summarizes a page of **https://api.topxai.xyz/docs**, where the full text is published in English and Chinese.

The site moved to api.topxai.xyz on 2026-11-13. The old address redirects, but most HTTP clients drop the `Authorization` header when a redirect changes host and the call fails with 401, so set the base URL to `https://api.topxai.xyz/v1` (or `https://api.topxai.xyz` for Anthropic SDKs).

- Sign in and create a key: https://api.topxai.xyz/keys
- Models and prices: https://api.topxai.xyz/pricing
- Documentation: https://api.topxai.xyz/docs
- Price calculator: https://api.topxai.xyz/tools/price-calculator
- API reference and OpenAPI 3.1: https://api.topxai.xyz/docs/api-reference · [openapi.json](openapi.json)
- Changelog: https://api.topxai.xyz/changelog · [CHANGELOG.md](CHANGELOG.md) · RSS https://api.topxai.xyz/changelog/feed.xml
- Blog: https://api.topxai.xyz/blog
- Support: the help button at the bottom right of any page, or support@topxai.xyz

## Quick start

Point the OpenAI or Anthropic SDK you already use at TopxAI; the TopxAI key goes where the SDK's API key would go.

```python
from openai import OpenAI

client = OpenAI(base_url="https://api.topxai.xyz/v1", api_key="sk-...")
reply = client.chat.completions.create(
    model="topx-arc",
    messages=[{"role": "user", "content": "Say hello in one sentence."}],
)
print(reply.choices[0].message.content)
```

```python
from anthropic import Anthropic

client = Anthropic(base_url="https://api.topxai.xyz", api_key="sk-...")
reply = client.messages.create(
    model="topx-arc",
    max_tokens=256,
    messages=[{"role": "user", "content": "Say hello in one sentence."}],
)
print(reply.content[0].text)
```

More in [examples/](examples/) and in [Connect your SDK](docs/connect-your-sdk.md).

## Endpoints

| Path | Dialect | Models |
| --- | --- | --- |
| `POST /v1/messages` | Anthropic Messages | every text model; preferred for `topx-pip`, `topx-arc`, `topx-orb` and `topx-cub`, converted for the others |
| `POST /v1/chat/completions` | OpenAI Chat Completions | every text model |
| `POST /v1/responses` | OpenAI Responses, stateless | `topx-pip-cyber`, `topx-arc-cyber`, `topx-orb-cyber`, `topx-preview`; `topx-arc`, `topx-orb`, `topx-cub` and `topx-pip` for Codex CLI |
| `POST /v1/images/generations`, `POST /v1/images/edits` | OpenAI Images | `topx-image-fast`, `topx-image` |
| `POST /v1/videos/generations`, `GET /v1/videos/{request_id}`, `GET /v1/videos/{request_id}/content` | Video jobs | `topx-video` |
| `POST /v1/systemone` | Decisions | `topx-decision` |
| `GET /v1/models` | OpenAI | the models your key can use |

The [API reference](docs/api-reference.md) lists what each endpoint takes and how requests in the other format are converted.

## Models

As `GET https://api.topxai.xyz/api/pricing` listed them on 2026-12-27: 12 TopxAI models. Prices are on https://api.topxai.xyz/pricing and in the same JSON (`topx_models[].price`); they are not repeated here because they change.

| Model | Name | What it is | Endpoint types |
| --- | --- | --- | --- |
| `topx-pip` | TopxAI Pip | Short, simple tasks: data extraction from documents, short summaries, labels and tags, typo and grammar fixes, training and learning materials, and chat. | `openai`, `openai-response`, `anthropic` |
| `topx-arc` | TopxAI Arc | Everyday writing and documents: drafting, mark-up and contract work, finance and accounting, math and statistics, actions in work tools, and web look-up and tool help. | `openai`, `openai-response`, `anthropic` |
| `topx-orb` | TopxAI Orb | Multi-step or high-stakes work: visual design and slides, coding, and data analysis. | `anthropic`, `openai`, `openai-response` |
| `topx-cub` | TopxAI Cub | The hardest work: long agent runs, large codebases, deep research and problems that need the most careful reasoning. | `anthropic`, `openai`, `openai-response` |
| `topx-pip-cyber` | TopxAI Pip Cyber | Fast text model with the refusal alignment removed, privately deployed by TopxAI on TopxAI's own compute cluster. | `openai`, `openai-response`, `anthropic` |
| `topx-arc-cyber` | TopxAI Arc Cyber | Text model with the refusal alignment removed, privately deployed by TopxAI on TopxAI's own compute cluster. | `openai`, `openai-response`, `anthropic` |
| `topx-orb-cyber` | TopxAI Orb Cyber | Most capable text model with the refusal alignment removed, privately deployed by TopxAI on TopxAI's own compute cluster. | `openai`, `openai-response`, `anthropic` |
| `topx-image-fast` | TopxAI Image Fast | Fast image generation and editing, billed per image. | `image-generation`, `image-edit` |
| `topx-image` | TopxAI Image | Detailed image generation and editing, billed per image. | `image-generation`, `image-edit` |
| `topx-video` | TopxAI Video | Video with sound from text, a first frame or reference images, billed per second. | `video-generation` |
| `topx-decision` | TopxAI Decision | Typed judgments through POST /v1/systemone, billed per input token. | `systemone` |
| `topx-preview` | TopxAI Preview | Preview model for trying a new model early. Stability and cache hits are not guaranteed. | `openai`, `openai-response`, `anthropic` |

Prices are fixed in USD per model, one price per model, paid from prepaid credit or a monthly plan. Every text request starts with a short TopxAI system prompt (about 315 tokens; about 500 on the Cyber models), billed as input tokens and normally read from the prompt cache on later turns. `topx-pip-cyber`, `topx-arc-cyber` and `topx-orb-cyber` are privately deployed by TopxAI on TopxAI's own compute cluster for security research and answer only accounts with Cyber access ([Cyber models](docs/cyber-models.md)); because fine-tuning may affect safety alignment, the model may produce biased, offensive or locally unlawful content, and users bear full responsibility for compliance and legal consequences. `topx-preview` is for trying a new model early: stability and cache hits are not guaranteed. Every model is covered by the same [Acceptable Use Policy](https://api.topxai.xyz/acceptable-use-policy).

## Documentation

### Getting started

- [What TopxAI is](docs/what-topxai-is.md) — A model API with its own model family, the TopxAI models: one base URL, one USD price per model, prepaid credit, and no stored prompts or completions.
- [Create an API key](docs/create-an-api-key-and-choose-a-route.md) — The TopxAI key form step by step: name, limits and route, why every key should use the Auto route, and the 403 refusals that a key can return.
- [Connect your SDK](docs/connect-your-sdk.md) — The base URL, every endpoint with its auth header, working examples for the OpenAI and Anthropic SDKs with TopxAI models, and what each error status means.
- [TopxAI API reference](docs/api-reference.md) — Every endpoint TopxAI serves, which TopxAI models each takes, the two ways to send the key, conversion notes, and the OpenAPI 3.1 file at /openapi.json.

### Integrations

- [Claude Code with TopxAI: ANTHROPIC_BASE_URL and the key](docs/use-topxai-with-claude-code.md) — Point Claude Code at https://api.topxai.xyz with two environment variables and pick topx-arc, topx-orb, topx-cub or topx-pip as its model.
- [Codex CLI custom model provider: model_providers in config.toml for TopxAI](docs/use-topxai-with-codex-cli.md) — Configure Codex CLI for TopxAI with an API key and a model such as topx-arc, topx-orb, topx-cub or topx-pip. Includes the installer and manual setup.
- [Cursor with TopxAI: override the OpenAI base URL](docs/use-topxai-with-cursor.md) — In Cursor, paste a TopxAI key as the OpenAI key, turn on the base URL override with https://api.topxai.xyz/v1 and add the model ids you want to chat with.
- [Cline and Roo Code with TopxAI: the OpenAI-compatible provider](docs/use-topxai-with-cline-and-roo-code.md) — Use OpenAI Compatible with base URL https://api.topxai.xyz/v1, a TopxAI key and a model id; in Roo Code also Anthropic with a custom base URL.
- [Continue with TopxAI: models in config.yaml](docs/use-topxai-with-continue.md) — Add TopxAI models to ~/.continue/config.yaml with provider openai or anthropic and apiBase, then use them for chat, edit and agents in VS Code or JetBrains.
- [Zed with TopxAI: OpenAI- and Anthropic-compatible providers](docs/use-topxai-with-zed.md) — Add TopxAI to Zed in settings.json as an openai_compatible provider and as an anthropic_compatible provider with prompt caching.
- [Aider with TopxAI: OPENAI_API_BASE and the model name](docs/use-topxai-with-aider.md) — Run aider against TopxAI with OPENAI_API_BASE=https://api.topxai.xyz/v1 and --model openai/topx-arc, or the Anthropic variables for prompt caching.
- [opencode with TopxAI: a custom provider in opencode.json](docs/use-topxai-with-opencode.md) — Declare TopxAI in opencode.json with @ai-sdk/openai-compatible, the base URL and the model ids, then pick them with /models.
- [Open WebUI with TopxAI: one OpenAI connection, every model](docs/use-topxai-with-open-webui.md) — Add https://api.topxai.xyz/v1 as an OpenAI API connection in Open WebUI; the model list fills from /v1/models and every text model is ready to chat.
- [LobeChat with TopxAI: the API Proxy Address setting](docs/use-topxai-with-lobechat.md) — Set the API Proxy Address of LobeChat’s OpenAI provider to https://api.topxai.xyz/v1, or OPENAI_PROXY_URL for a deployment, and fetch the model list.
- [Cherry Studio with TopxAI: first chat and endpoint setup](docs/use-topxai-with-cherry-studio.md) — Connect a TopxAI key to Cherry Studio, choose the right endpoint, and diagnose the first request without guessing URL suffixes.
- [ChatBox with TopxAI: a custom provider](docs/use-topxai-with-chatbox.md) — In ChatBox, add a custom provider in OpenAI API compatible mode with host https://api.topxai.xyz and path /v1/chat/completions, then add the model ids.
- [LangChain with TopxAI: ChatTopxAI from the langchain-topxai package](docs/use-topxai-with-langchain.md) — Call TopxAI chat models from LangChain in Python with ChatTopxAI from langchain-topxai. ChatOpenAI with a base URL still works, also for the Responses API.
- [Vercel AI SDK with TopxAI: createOpenAI, createAnthropic and openai-compatible](docs/use-topxai-with-vercel-ai-sdk.md) — Create an AI SDK provider with baseURL https://api.topxai.xyz/v1 and a TopxAI key, then use generateText or streamText with any TopxAI text model.
- [LiteLLM with TopxAI: proxy config and the Python SDK](docs/use-topxai-with-litellm.md) — Route LiteLLM to TopxAI with model openai/<id> and api_base https://api.topxai.xyz/v1, in the proxy’s model_list or a completion() call.
- [Dify with TopxAI: the OpenAI-API-compatible provider](docs/use-topxai-with-dify.md) — Add each TopxAI model to Dify through the OpenAI-API-compatible provider with endpoint https://api.topxai.xyz/v1, your key and the model id.
- [n8n with TopxAI: an OpenAI credential with a base URL](docs/use-topxai-with-n8n.md) — Create an OpenAI credential in n8n with base URL https://api.topxai.xyz/v1 and a TopxAI key, then use TopxAI text models in the Chat Model and AI Agent nodes.
- [llm CLI with TopxAI: extra-openai-models.yaml](docs/use-topxai-with-llm-cli.md) — Register TopxAI models in llm’s extra-openai-models.yaml with api_base https://api.topxai.xyz/v1, store the key with llm keys set, and prompt from the shell.
- [Hosted MCP servers: images and video in any MCP client](docs/mcp-servers.md) — Two MCP servers put TopxAI image and video generation in Claude Code, Cursor, VS Code and other MCP clients with your API key. Setup, tools and costs.

### Routes and pricing

- [Routes and the Auto route](docs/routes-and-the-auto-route.md) — One Auto-route key reaches every TopxAI model at one USD price per model. What happens when a line fails, and what earlier single-route keys can call.
- [How requests are billed](docs/how-requests-are-billed.md) — Billing units of the TopxAI models, the TopxAI system prompt, one price at any length or hour, the charge rule, and the up-front reservation and settlement.
- [Reading your usage log](docs/reading-your-usage-log.md) — What each row of the TopxAI usage log shows for a model request: tokens, model, route and charge; how to filter the log, and which content is never recorded.
- [Web search on TopxAI models: when a search runs and what it costs](docs/web-search.md) — topx-pip, topx-arc, topx-orb and topx-cub search the web when asked, on a model that runs searches. Each search is charged; pages read bill as input.
- [Prompt caching on TopxAI models, and how to turn the default off](docs/prompt-caching.md) — topx-orb and topx-cub take cache_control breakpoints and cache by default; every other TopxAI text model caches automatically. Prices and how to opt out.

### Models

- [TopxAI models](docs/topxai-models.md) — Every TopxAI model: what it is for, its endpoints, limits and price, and how to read the live list from /api/pricing and /v1/models.
- [Cyber models: topx-pip-cyber, topx-arc-cyber and topx-orb-cyber](docs/cyber-models.md) — Three security-research text models with the refusal alignment removed, privately deployed by TopxAI on its own compute cluster: access, limits, prices.
- [TopxAI Decision (topx-decision)](docs/decision-model.md) — Typed judgments with probabilities through POST /v1/systemone: question types, request and response, images, limits, errors and the price.
- [Image generation](docs/image-generation.md) — topx-image-fast and topx-image: the two endpoints, prices by size class, several images in one request, edits with reference images, and image links.
- [Video generation](docs/video-generation.md) — topx-video: video from text, a first or last frame, keyframes, reference images or preset voices, with limits, polling, per-second prices and refunds.

### Payments and credit

- [Top up with a card, Alipay or WeChat Pay](docs/top-up-with-a-card.md) — Add USD credit with Visa, Mastercard, Alipay, WeChat Pay, Apple Pay or Google Pay on the Waffo checkout that the Wallet page opens.
- [Pay with crypto](docs/pay-with-crypto.md) — Top up with USDT or USDC through a NOWPayments invoice: what to send, how long confirmation takes, and what happens if you send too little.
- [Gift cards and credit codes](docs/gift-cards-and-credit-codes.md) — Buy a single-use TopxAI credit code, redeem it on any account, and see what the User Agreement says about refunds for gift cards and credit codes.
- [Monthly plans: credit, weekly unlocks, perks and renewal](docs/monthly-plans.md) — Four monthly plans give more credit than they cost: how credit unlocks and shows, tier perks, the cloud computer, renewal, cancelling and the 48-hour refund.

### Troubleshooting

- [Common error responses](docs/common-error-responses.md) — Every HTTP status, error code and reason that the TopxAI API returns, what each one means, and what to change in the request before you retry it.
- [The model works in curl but not in my tool](docs/the-model-works-in-curl-but-not-in-my-tool.md) — Seven places where a tool differs from the working curl: base URL, auth header, model id, key route and limits, IP whitelist, endpoints per model, timeouts.
- [Sign-in and account](docs/sign-in-and-account.md) — How sign-in works, how sessions, devices and TopxAI Desktop sign-ins are managed, the regional service notice, and how to reach support.

### Privacy and policies

- [What TopxAI stores and what it never stores](docs/what-topxai-stores-and-what-it-never-stores.md) — Request and response content is processed in memory and never stored; here is what the usage log, account and payment records keep, and for how long.
- [Acceptable use and abuse reports](docs/acceptable-use-and-abuse-reports.md) — The six prohibited content categories, how enforcement works, why the Cyber models are no exception, and how to report abuse.

## Retention and policies

Prompts, completions and uploaded files are relayed in memory and never written to disk; the usage log keeps token counts, model names, routes and request ids. Details: [Privacy Policy](https://api.topxai.xyz/privacy-policy), [User Agreement](https://api.topxai.xyz/user-agreement), [Acceptable Use Policy](https://api.topxai.xyz/acceptable-use-policy).

## About TopxAI

TopxAI makes this model API and TopxAI Desktop, the app for macOS and Windows at https://topxai.xyz/. Announcements: [X @Topx_AI](https://x.com/Topx_AI).

## Contributing

The summaries here are generated from the site's sources, so a correction belongs on the page it summarizes: open an issue or write to support@topxai.xyz.

## License

The documentation in this repository is released under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); the code snippets under `examples/` are public domain (CC0).
