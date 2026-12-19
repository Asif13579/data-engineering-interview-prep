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
