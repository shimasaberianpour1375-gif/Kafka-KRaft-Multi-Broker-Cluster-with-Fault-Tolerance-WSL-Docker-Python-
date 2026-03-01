# Kafka Distributed Systems Sandbox

A containerized Apache Kafka cluster running in **KRaft mode** inside a Linux (WSL) environment, with Python-based producers and consumers and infrastructure-level monitoring.

This project demonstrates practical knowledge of distributed systems, Kafka internals, container networking, and fault tolerance testing.

---

## Architecture

- 2 Kafka brokers (KRaft mode, no ZooKeeper)
- Replication factor: 2
- 2 partitions per topic
- Internal and external listener configuration
- Persistent Docker volumes
- Python producer and consumer clients
- Bash-based monitoring automation

```
WSL (Ubuntu)
│
├── Docker Engine
│   ├── kafka1 (broker + controller)
│   └── kafka2 (broker + controller)
│
└── Python Clients
    ├── producer.py
    └── consumer.py
```

---

## Key Capabilities Demonstrated

- Kafka deployment using Docker Compose
- Multi-broker KRaft cluster configuration
- Listener and advertised listener configuration
- Topic creation and metadata inspection
- Partition-based parallelism validation
- Offset tracking and consumer behavior analysis
- Broker failure simulation and recovery validation
- Host and container-level monitoring
- Automated diagnostic snapshot collection

---

## Kafka Configuration Highlights

- Multi-listener setup (INTERNAL / EXTERNAL / CONTROLLER)
- Inter-broker communication over internal listener
- External access via host-mapped ports
- Replicated internal topics
- Persistent storage using Docker volumes
- KRaft controller quorum configuration

---

## Running the Project

### Start the cluster

```bash
docker compose up -d
```

### Create topic (if not already created)

```bash
docker exec -it kafka1 bash -lc \
"/opt/kafka/bin/kafka-topics.sh --create \
--topic test-topic \
--bootstrap-server kafka1:19092 \
--partitions 2 \
--replication-factor 2"
```

### Activate Python virtual environment

```bash
source venv/bin/activate
```

### Run producer

```bash
python producer.py
```

### Run consumer

```bash
python consumer.py
```

### Run monitoring snapshot

```bash
./monitor.sh
```

---

## Fault Tolerance Validation

- Produced and consumed live data
- Stopped one broker during active traffic
- Observed continued consumption
- Verified leader election and ISR behavior
- Restarted broker and confirmed automatic re-synchronization
- No data loss observed

---

## Monitoring

### Host-level

```bash
top
free -h
df -h
uptime
```

### Container-level

```bash
docker ps
docker stats --no-stream
docker logs --tail 80 kafka1
```

### Automated snapshot output

```
monitor_logs/YYYY-MM-DD_HH-MM-SS/
```

---

## Technologies Used

- Ubuntu (WSL)
- Docker Engine
- Apache Kafka 3.7.0 (KRaft mode)
- Python 3 + kafka-python
- Bash
- Git

---

## Purpose

This repository serves as a distributed systems sandbox designed to demonstrate:

- Practical Kafka operations knowledge
- Understanding of replication and leader election
- Infrastructure debugging capability
- Container networking configuration
- Operational readiness for production-like environments
