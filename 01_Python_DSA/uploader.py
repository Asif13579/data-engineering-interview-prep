import io
import pandas as pd
from fastapi import FastAPI, UploadFile, File

app=FastAPI()

@app.post("/upload")
async def upload_file(file: UploadFile=File(...)):
    return {
        'filename':file.filename,
        'content-type':file.content_type
    }

@app.post("/upload-csv")
async def upload_csv(file:UploadFile=File(...)):
    contents=await file.read()
    df=pd.read_csv(io.BytesIO(contents))
    return {
        'rows':len(df),
        'columns':list(df.columns),
        'data':df.head(5).to_dict(orient='records')
    }

