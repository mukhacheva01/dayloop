from datetime import datetime, timezone
import json, os
from fastapi import FastAPI, HTTPException, Query
from pydantic import BaseModel, Field, field_validator
from sqlalchemy import Boolean, DateTime, Integer, String, create_engine, select
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column, sessionmaker
import redis
DATABASE_URL=os.getenv('DATABASE_URL','sqlite:///./dayloop.db')
engine=create_engine(DATABASE_URL,connect_args={'check_same_thread':False} if DATABASE_URL.startswith('sqlite') else {})
SessionLocal=sessionmaker(engine,expire_on_commit=False)
queue=redis.from_url(os.getenv('REDIS_URL','redis://localhost:6379/0'),decode_responses=True)
class Base(DeclarativeBase): pass
class Task(Base):
    __tablename__='tasks'
    id:Mapped[int]=mapped_column(Integer,primary_key=True)
    title:Mapped[str]=mapped_column(String(160),index=True)
    notes:Mapped[str]=mapped_column(String(4000),default='')
    due_at:Mapped[datetime|None]=mapped_column(DateTime(timezone=True),nullable=True,index=True)
    recurring:Mapped[bool]=mapped_column(Boolean,default=False)
    completed:Mapped[bool]=mapped_column(Boolean,default=False,index=True)
    created_at:Mapped[datetime]=mapped_column(DateTime(timezone=True),default=lambda:datetime.now(timezone.utc))
class TaskIn(BaseModel):
    title:str=Field(min_length=1,max_length=160)
    notes:str=Field(default='',max_length=4000)
    due_at:datetime|None=None
    recurring:bool=False
    @field_validator('due_at')
    @classmethod
    def normalize(cls,v):
        return v.replace(tzinfo=timezone.utc) if v and v.tzinfo is None else v
class TaskUpdate(BaseModel):
    title:str|None=Field(default=None,min_length=1,max_length=160)
    notes:str|None=Field(default=None,max_length=4000)
    due_at:datetime|None=None
    recurring:bool|None=None
    completed:bool|None=None
class TaskOut(BaseModel):
    id:int;title:str;notes:str;due_at:datetime|None;recurring:bool;completed:bool;created_at:datetime
    model_config={'from_attributes':True}
app=FastAPI(title='Dayloop API',version='1.0.0')
@app.on_event('startup')
def startup(): Base.metadata.create_all(engine)
def get_task(db,task_id):
    x=db.get(Task,task_id)
    if not x: raise HTTPException(404,'Task not found')
    return x
@app.get('/health')
def health(): return {'status':'ok','service':'dayloop-api'}
@app.post('/api/tasks',response_model=TaskOut,status_code=201)
def create(p:TaskIn):
    with SessionLocal() as db:
        x=Task(**p.model_dump());db.add(x);db.commit();db.refresh(x)
        if x.due_at: queue.zadd('reminders',{json.dumps({'task_id':x.id,'title':x.title}):x.due_at.timestamp()})
        return x
@app.get('/api/tasks',response_model=list[TaskOut])
def list_tasks(include_completed:bool=False,q:str|None=Query(default=None,max_length=100),limit:int=Query(50,ge=1,le=100),offset:int=Query(0,ge=0)):
    with SessionLocal() as db:
        s=select(Task).order_by(Task.completed,Task.due_at.is_(None),Task.due_at).limit(limit).offset(offset)
        if not include_completed:s=s.where(Task.completed.is_(False))
        if q:s=s.where(Task.title.ilike(f'%{q}%'))
        return list(db.scalars(s))
@app.get('/api/tasks/{task_id}',response_model=TaskOut)
def read(task_id:int):
    with SessionLocal() as db:return get_task(db,task_id)
@app.patch('/api/tasks/{task_id}',response_model=TaskOut)
def update(task_id:int,p:TaskUpdate):
    with SessionLocal() as db:
        x=get_task(db,task_id)
        for k,v in p.model_dump(exclude_unset=True).items():setattr(x,k,v)
        db.commit();db.refresh(x);return x
@app.delete('/api/tasks/{task_id}',status_code=204)
def remove(task_id:int):
    with SessionLocal() as db:db.delete(get_task(db,task_id));db.commit()
