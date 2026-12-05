"""Chat Completions through TopxAI with the OpenAI SDK.

Every TopxAI text model works here (topx-pip, topx-arc, topx-orb and the
others on https://api.topxai.xyz/pricing); the TopxAI key goes where the
OpenAI key would go.
"""
from openai import OpenAI

client = OpenAI(base_url="https://api.topxai.xyz/v1", api_key="sk-...")
reply = client.chat.completions.create(
    model="topx-arc",
    messages=[{"role": "user", "content": "Say hello in one sentence."}],
)
print(reply.choices[0].message.content)
