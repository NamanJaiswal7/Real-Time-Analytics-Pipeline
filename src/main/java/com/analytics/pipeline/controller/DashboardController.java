package com.analytics.pipeline.controller;

import com.analytics.pipeline.model.Metric;
import com.analytics.pipeline.repository.TimeScaleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

@RestController
@RequestMapping("/api/dashboard")
@RequiredArgsConstructor
public class DashboardController {

    private final RedisTemplate<String, Object> redisTemplate;
    private final TimeScaleRepository timeScaleRepository;
    private static final String METRIC_KEY_PREFIX = "metric:";

    @GetMapping("/realtime")
    public Map<String, Long> getRealTimeMetrics() {
        Map<String, Long> metrics = new HashMap<>();
        Set<String> keys = redisTemplate.keys(METRIC_KEY_PREFIX + "*");

        if (keys != null) {
            for (String key : keys) {
                String eventType = key.replace(METRIC_KEY_PREFIX, "");
                Object value = redisTemplate.opsForValue().get(key);
                if (value != null) {
                    metrics.put(eventType, Long.parseLong(value.toString()));
                }
            }
        }
        return metrics;
    }

    @GetMapping("/history")
    public List<Metric> getHistoricalMetrics() {
        // Return last hour of metrics
        Instant oneHourAgo = Instant.now().minus(1, ChronoUnit.HOURS);
        return timeScaleRepository.findByWindowStartAfter(oneHourAgo);
    }
}
