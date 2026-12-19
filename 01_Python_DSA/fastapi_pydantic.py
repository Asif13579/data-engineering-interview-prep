from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse

app=FastAPI()

class EmployeeNotFound(Exception):
    def __init__(self, emp_id:int):
        self.emp_id=emp_id


@app.exception_handler(EmployeeNotFound)
async def employee_not_found_handler(
    request:Request,
    exc: EmployeeNotFound
):
    return JSONResponse(
        status_code=404,
        content={
            "success":False,
            "message":f"Employee {exc.emp_id} not found"
        }
    )

@app.get("/employees/{emp_id}")
def get_employee(emp_id:int):
    if emp_id!=1:
        raise EmployeeNotFound(emp_id)

    return {'emp_id':1,"name":"Ravi"}

##########################################################
'''validation error responses."
Interview questions
Question	Correct answer
What is HTTPException?	Used to raise HTTP errors with status codes and details.
What is 404?	Resource not found.
What is 400?	Bad request.
What is 401?	Authentication required or invalid authentication.
What is 403?	Access forbidden.
What is 422?	Request validation failed.
What is 500?	Internal server error.
Why custom exceptions?	Consistent application-specific error handling. '''

