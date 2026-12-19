from fastapi import FastAPI
app=FastAPI()

@app.get("/")

def home():
    return {'message':'Welcome to FastAPI'}

# from fastapi import FastAPI
# app=FastAPI()

# employees=[]

# @app.get("/employees")
# def get_employees():
#     return employees

# @app.post("/employees")
# def create_employee(employee:dict):
#     employees.append(employee)
#     return {'message':'Employee created'}


# @app.put("/employees/{emp_id}")
# def update_emloyee(emp_id:int,employee:dict):
#     return {
#         "emp_id":emp_id,
#         "updated_data":employee
#     }

# @app.delete("/employees/{emp_id}")
# def delete_employee(emp_id:int):
#     return {"message":f"Employee {emp_id} deleted"}


# @app.get("/employees/{emp_id}")
# def get_employee(emp_id:int):
#     return {'employee_id':emp_id}

# @app.get("/employees")
# def filter_employees(department:str,limit:int=10):
#     return {
#         "department":department,
#         "limit":limit
#     }

# from fastapi import FastAPI
# from pydantic import BaseModel
# app=FastAPI()

# class Employee(BaseModel):
#     name:str 
#     age: int
#     salary:float

# @app.post("/employees")
# def create_employee(employee: Employee):
#     return {
#         "message":"Employee created",
#         "data":employee.model_dump()
#     }

# from fastapi import Depends
# def get_database():
#     return "Database connection"

# @app.get("/employees")
# def get_employees(db=Depends(get_database)):
#     return {
#         "message":"Fetching employees",
#         "database":db
#     }

# @app.get("/sync")
# def sync_api():
#     return {'message':'Sync API'}

# import asyncio

# @app.get("/async")
# async def async_api():
#     await asyncio.sleep(2)
#     return {'message':'Async API'}


from datetime import datetime, timedelta, timezone
from jose import jwt

SECRET_KEY="supersecretjwt"
ALGORITHM = "HS256"

def create_access_token(data: dict):
    payload=data.copy()

    expire=datetime.now(timezone.utc)+timedelta(minutes=30)
    payload.update({'exp':expire})

    token=jwt.encode(
        payload,
        SECRET_KEY,
        algorithm=ALGORITHM
    )
    return token
