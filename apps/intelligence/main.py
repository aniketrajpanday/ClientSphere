from fastapi import FastAPI
from pydantic import BaseModel,Field
from typing import List
app=FastAPI(title="ClientSphere Sales Intelligence",version="1.0.0")
class Deal(BaseModel):
 value:float=Field(ge=0)
 stage:str
 probability:int=Field(ge=0,le=100)
class Forecast(BaseModel): deals:List[Deal]
@app.get('/health')
def health(): return {'status':'ok'}
@app.post('/forecast')
def forecast(body:Forecast):
 total=sum(d.value for d in body.deals)
 weighted=sum(d.value*d.probability/100 for d in body.deals)
 return {'deal_count':len(body.deals),'pipeline_value':round(total,2),'weighted_forecast':round(weighted,2)}
