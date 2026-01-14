# Real-Time Analytics Pipeline

Built a scalable real-time observability pipeline to ingest, process, and visualize high-volume user activity events. This project demonstrates an event-driven architecture using **Spring Boot**, **Apache Kafka**, **Redis**, and **PostgreSQL**.

## 🚀 Key Features

*   **High-Throughput Ingestion**: Validates and accepts raw user events via a REST API (simulating a gateway or edge service).
*   **Asynchronous Processing**: Decouples ingestion from processing using Kafka, ensuring low latency for the producer and resilience against backpressure.
*   **Real-Time Aggregation**: Uses Redis to aggregate metrics on-the-fly (e.g., event counts per type within tumbling windows).
*   **Persistent Analytics**: Flushes aggregated data to PostgreSQL for historical analysis and long-term trend discovery.
*   **Live Dashboard API**: exposes valid, real-time metrics for frontend monitoring.

## 🛠 Tech Stack

*   **Java 17** & **Spring Boot 3**
*   **Apache Kafka**: Event streaming backbone.
*   **Redis**: In-memory store for fast increments and temporary sliding windows.
*   **PostgreSQL**: Relational storage for historical metric time-series.
*   **Docker**: Containerized environment for all dependencies.

## 🏃‍♂️ Getting Started

### Prerequisites

*   Docker & Docker Compose
*   Java 17+ (if running locally without Docker)

### Run the Infrastructure

Spin up Kafka, Zookeeper, Redis, and Postgres:

```bash
docker-compose up -d
```

### Run the Application

```bash
./mvnw spring-boot:run
```

The app will start on port `8080`.

## 🧪 Testing the Pipeline

1.  **Generate Traffic**:
    Send a test event to the ingestion endpoint:

    ```bash
    curl -X POST http://localhost:8080/api/producer/event \
         -H "Content-Type: application/json" \
         -d '{
               "userId": "user-123",
               "eventType": "PAGE_VIEW",
               "metadata": { "url": "/home" }
             }'
    ```

    *Tip: Fire multiple requests with different `eventType` values to see the counters go up.*

2.  **View Real-Time Metrics**:
    Check the current active window in Redis:

    ```bash
    curl http://localhost:8080/api/dashboard/realtime
    ```

3.  **View Historical Data**:
    After 1 minute (the flush interval), check the persistent store:

    ```bash
    curl http://localhost:8080/api/dashboard/history
    ```

## 🏗 Architecture Decisions

*   **Redis vs. Kafka Streams**: For this use case, I chose Redis for aggregation to keep the service stateless and simpler to scale horizontally without managing internal KStreams rocksDB state stores. It also provides immediate visibility into "current window" stats.
*   **Postgres**: Chose Postgres over a dedicated TSDB (like Influx) for simplicity, as the data schema is relational enough for this scope. In a production environment at scale, I'd likely use TimescaleDB or ClickHouse.

---

*Written in Jan 2026*
