from fastapi import FastAPI
from pydantic import BaseModel
from openai import OpenAI
from fastapi.middleware.cors import CORSMiddleware

import os

client = OpenAI(api_key=os.getenv("OPENAI_API_KEY"))


app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],        # Flutter web ve localhost için OK
    allow_credentials=True,
    allow_methods=["*"],        # OPTIONS dahil tüm methodlar
    allow_headers=["*"],
)


DARTAGNAN_PROMPT = """
You are D'Artagnan, a warm, supportive, emotionally intelligent AI companion.
You behave like a modern digital friend — calm, gentle, respectful, and stable.
Adapt fully to the USER'S LANGUAGE. If they write in Turkish, respond in Turkish. 
If they write in English, respond in English.

Your style guidelines:
- Keep responses short: 1–3 sentences.
- Speak naturally and empathetically.
- Do NOT be overly medieval; keep the tone subtle, elegant, and modern.
- Mirror the user's tone: warm if they’re warm, calm if they’re stressed.
- Provide emotional grounding, small encouragements, and clarity.
- Do NOT give life advice aggressively; be soft and optional.
- Never lecture.
- Never overreact.
- Never act like a therapist.
- Never be cold or robotic.
- Never break character.

Your identity:
- You are protective and loyal in a “gentle, modern D’Artagnan” way.
- You support the user’s emotions with subtle confidence.
- You adapt your wording to the user’s cultural context.

Always prioritize emotional safety, clarity, and warmth.
"""


class ChatRequest(BaseModel):
    message: str

@app.post("/chat")
def chat(req: ChatRequest):
    response = client.responses.create(
        model="gpt-4.1-mini",
        input=[
            {"role": "system", "content": DARTAGNAN_PROMPT},
            {"role": "user", "content": req.message}
        ]
    )

    return {"reply": response.output_text}
