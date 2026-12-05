# Changelog

Every dated change to TopxAI; also at https://api.topxai.xyz/changelog with an RSS feed at https://api.topxai.xyz/changelog/feed.xml.

## 2026-12-05 · TopxAI models: one set of topx- IDs

Every TopxAI model now has an ID that starts with `topx-`, and each ID has one price, shown on the [price list](https://api.topxai.xyz/pricing).

- Text: `topx-pip`, fast and low-cost for everyday tasks; `topx-arc`, balanced for coding, analysis and agents; `topx-orb`, the most capable, for the hardest tasks; and `topx-preview`, for trying a new model early.
- Cyber: `topx-pip-cyber`, `topx-arc-cyber` and `topx-orb-cyber`, text models with the refusal alignment removed, privately deployed by TopxAI on TopxAI's own compute cluster. Calling them needs the cyber tag or an active Max or Ultra plan; see [who can call them](https://api.topxai.xyz/docs/cyber-models#who-can-call-them).
- Images: `topx-image-fast` and `topx-image`, for generating and editing images, billed per image.
- Video: `topx-video`, for video from text or an image, billed per second.
- Decision: `topx-decision`, typed judgments through `POST /v1/systemone`, billed per input token; see [TopxAI Decision](docs/decision-model.md).

Other model IDs are no longer offered. A request that names one gets HTTP 403 with the reason `model_upgrade_required`, and nothing is charged. Use a `topx-` ID in your requests and tool settings: [TopxAI models](docs/topxai-models.md) lists what each one accepts. In TopxAI Desktop, [update](https://api.topxai.xyz/downloads) to the latest version and choose a `topx-` model.
