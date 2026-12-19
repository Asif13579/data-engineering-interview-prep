from fastapi import FastAPI, Request
import time 

app=FastAPI()

@app.middleware('http')
async def log_requests(request: Request, call_next):
    start_time=time.time()
    print("Request received:",request.url.path)
    response=await call_next(request)
    process_time=time.time()-start_time
    print("Processing time:",process_time)
    return response

@app.get("/")
def home():
    return {'message':'Hello FastAPI'}

@app.middleware('http')
async def add_custom_header(request:Request,call_next):
    response=await call_next(request)
    response.headers['X-App-Name']='EmployeeAPI'
    return response


