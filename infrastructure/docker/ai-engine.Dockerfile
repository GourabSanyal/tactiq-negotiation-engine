FROM python:3.12-slim

WORKDIR /app

COPY services/ai-engine /app

RUN pip install --no-cache-dir .

EXPOSE 8000

CMD ["python", "-m", "ai_engine.main"]
