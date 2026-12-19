from pydantic import BaseModel
from fastapi import FastAPI
import joblib


app=FastAPI()

model=joblib.load("salary_model.pk1")

class PredictionInput(BaseModel):
    age:float
    salary:float

@app.post("/predict")
def predict(data: PredictionInput):
    features=[[data.age,data.salary]]
    prediction=model.predict(features)

    return {
        "prediction":prediction.tolist()
    }


