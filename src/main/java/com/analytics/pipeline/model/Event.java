package com.analytics.pipeline.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;
import java.util.Map;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Event {
    private String eventId;
    private String userId;
    private String eventType;
    private Instant timestamp;
    private Map<String, Object> metadata;
}
