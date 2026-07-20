from fastapi import FastAPI

app = FastAPI(title="Inventory API", version="1.0.0")

@app.get("/")
def read_root():
    return {"status": "OK", "message": "API is running securely!"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}
