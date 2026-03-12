from fastapi import FastAPI

app = FastAPI(title="legal-ai-crm")


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}
