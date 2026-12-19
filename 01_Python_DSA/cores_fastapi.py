from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware

app=FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=['http://localhost:3000'],
    allow_credentials=True,
    allow_methods=['GET','POST','PUT','DELETE'],
    allow_headers=['Authorization','Content-Type']
)

@app.get('/employees')
def get_employees():
    return {'employees':['Ravi','Priya']}


employees = {
    1: "Ravi",
    2: "Priya",
    3: "Amit"
}

@app.get('/employees/{emp_id}')
def get_employee(emp_id:int):
    if emp_id not in employees:
        raise HTTPException(status_code=404,detail="Employee not found")
    return {
        'emp_id':emp_id,
        'name':employees[emp_id]
    }

@app.get('/divide')
def divide(a:float,b:float):
    try:
        result=a/b
        return {'result':result}

    except ZeroDivisionError:
        raise HTTPException(
            status_code=400,
            detail="Cannot divide by zero"
        )

