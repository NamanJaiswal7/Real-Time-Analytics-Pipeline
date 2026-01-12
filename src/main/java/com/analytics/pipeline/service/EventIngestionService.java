package com.analytics.pipeline.service;

import com.analytics.pipeline.model.Event;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
@Slf4j
public class EventIngestionService {

    private final MetricsAggregator metricsAggregator;

    @KafkaListener(topics = "user-activity-events", groupId = "analytics-group")
    public void consumeEvent(Event event) {
        log.info("Consumed event: {}", event);
        metricsAggregator.aggregate(event);
    }
}
