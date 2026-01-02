from fastapi import FastAPI
from pydantic import BaseModel
from severity_model import predict_severity
from firebase_config import db

app = FastAPI()

class AccidentData(BaseModel):
    latitude: float
    longitude: float
    speed: int
    impact_force: int

@app.post("/simulate-accident")
def simulate_accident(data: AccidentData):

    severity = predict_severity(data.speed, data.impact_force)

    accident = {
        "latitude": data.latitude,
        "longitude": data.longitude,
        "speed": data.speed,
        "impact_force": data.impact_force,
        "severity": severity
    }

    db.collection("accidents").add(accident)

    return {
        "message": "Accident detected",
        "severity": severity,
        "ambulance_status": "Nearest ambulance allocated"
    }