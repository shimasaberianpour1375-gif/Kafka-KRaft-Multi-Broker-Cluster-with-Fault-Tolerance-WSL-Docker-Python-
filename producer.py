import json
import time
from kafka import KafkaProducer

TOPIC = "test-topic"
BROKER = "localhost:9092"

producer = KafkaProducer(
    bootstrap_servers=BROKER,
    value_serializer=lambda v: json.dumps(v).encode("utf-8"),
    acks="all",          # wait for broker acknowledgement
    linger_ms=5          # tiny batching for throughput
)

start = time.time()

for i in range(1000):
    event = {
        "event_id": i,
        "user_id": i % 50,
        "event_type": "click",
        "event_time": time.time()
    }
    producer.send(TOPIC, value=event)

producer.flush()

elapsed = time.time() - start
print(f"Produced 1000 messages in {elapsed:.2f}s ({1000/elapsed:.1f} msg/s)")

