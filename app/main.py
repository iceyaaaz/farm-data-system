from fastapi import FastAPI

app = FastAPI()

@app.get('/')
async def root():
    return {'message':'hello'}

from fastapi import Depends
from sqlalchemy import text
from sqlalchemy.orm import Session
from app.database import get_db

@app.get("/db-check")
def db_check(db: Session = Depends(get_db)):
    count = db.execute(text("SELECT COUNT(*) FROM pigs")).scalar()
    return {"pig_count": count}