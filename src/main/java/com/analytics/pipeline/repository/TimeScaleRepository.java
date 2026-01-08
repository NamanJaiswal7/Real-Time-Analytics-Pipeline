package com.analytics.pipeline.repository;

import com.analytics.pipeline.model.Metric;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.Instant;
import java.util.List;

@Repository
public interface TimeScaleRepository extends JpaRepository<Metric, Long> {
    List<Metric> findByWindowStartAfter(Instant time);
}
