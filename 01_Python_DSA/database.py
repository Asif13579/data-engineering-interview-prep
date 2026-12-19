from sqlalchemy import create_engine,inspect
from sqlalchemy.orm import sessionmaker, declarative_base

DATABASE_URL = "postgresql://postgres:Welcome$401@localhost:5432/interview_prep"

engine=create_engine(DATABASE_URL)
SessionLocal=sessionmaker(autocommit=False,autoflash=False,bind=engine)

Base=declarative_base()

# Database dependency
def get_db():
    db=SessionLocal()
    try:
        yield db
    finally:
        db.close()


# Check database connection
try:
    with engine.connect() as connection:
        print("Database connected successfully!")
    # Print database table names
    inspector=inspect(engine)

    # Print schemas
    schemas=inspector.get_schema_names()
    print("\nAvailable schemas:")
    
    for schema in schemas:
        print(schema)

    # Print tables inside practice schema
    tables=inspector.get_table_names(schema='practice')

    print("Tables available in database:")

    for table in tables:
        print(table)

except Exception as e:
    print("Database connection failed:",e)

