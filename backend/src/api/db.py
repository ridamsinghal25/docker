import os
import sqlmodel
from sqlmodel import Session, SQLModel


DATABASE_URL = os.environ.get("DATABASE_URL")

if not DATABASE_URL:
    raise NotImplementedError("DATABASE_URL is not set")


engine = sqlmodel.create_engine(DATABASE_URL)

# databases models
def init_db():
    print("Creating database tables")
    SQLModel.metadata.create_all(engine)


def get_session():
    with Session(engine) as session:
        yield session