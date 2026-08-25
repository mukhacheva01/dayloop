import json,os,time
from datetime import datetime,timezone
import redis
q=redis.from_url(os.getenv('REDIS_URL','redis://localhost:6379/0'),decode_responses=True)
print('Dayloop worker online',flush=True)
while True:
    now=datetime.now(timezone.utc).timestamp()
    for raw in q.zrangebyscore('reminders',0,now):
        q.zrem('reminders',raw);print('reminder due',json.loads(raw),flush=True)
    time.sleep(2)
