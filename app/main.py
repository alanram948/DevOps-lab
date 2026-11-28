import os
from fastapi import FastAPI

app = FastAPI()
APP_ENV = os.getenv("APP_ENV", "local")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")


@app.get("/")
def read_root():

    return {"status": "online", "enviroment": APP_ENV, "version": APP_VERSION}


@app.get("/health")
def health_check():

    return {"health": True}
