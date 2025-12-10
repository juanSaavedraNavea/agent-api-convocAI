from fastapi import FastAPI

app = FastAPI(
    title="Convoc Agent API",
    version="0.1.0",
)


@app.get("/health")
def health_check():
    return {"status": "ok"}


@app.get("/")
def root():
    return {"message": "Convoc Agent API running 🚀"}
