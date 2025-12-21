import json
from kafka import KafkaConsumer

TOPIC = "test-topic"
BROKER = "localhost:9092"

consumer = KafkaConsumer(
    TOPIC,
    bootstrap_servers=BROKER,
    auto_offset_reset="earliest",
    enable_auto_commit=True,
    value_deserializer=lambda v: json.loads(v.decode("utf-8"))
)

for message in consumer:
    print(
        f"Partition={message.partition} "
        f"Offset={message.offset} "
        f"EventID={message.value['event_id']}"
    )
