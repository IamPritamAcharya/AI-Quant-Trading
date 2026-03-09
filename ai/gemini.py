import google.generativeai as genai
import os
from dotenv import load_dotenv

load_dotenv()

GEMINI_KEY = os.getenv("GEMINI_API_KEY")

gen_model = None

if GEMINI_KEY:

    genai.configure(api_key=GEMINI_KEY)

    models = genai.list_models()

    model_name = None

    for m in models:

        if "generateContent" in m.supported_generation_methods:

            model_name = m.name

            break

    if model_name:

        gen_model = genai.GenerativeModel(model_name)


def generate_ai_decision(price, pred, crash, signal):

    if not gen_model:
        return "Gemini API not configured"

    prompt = f"""
    Institutional Trading AI:

    Price: {price}
    Predicted: {pred}
    Crash Risk: {crash}
    Signal: {signal}

    Provide market insight and recommendation.
    """

    response = gen_model.generate_content(prompt)

    return response.text