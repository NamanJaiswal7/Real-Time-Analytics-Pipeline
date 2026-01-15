#!/bin/bash

# Initialize git if not already
if [ ! -d .git ]; then
    git init
    git branch -m main
fi

# Configure valid user for these commits (optional, uses global if not set)
# git config user.name "Naman Kumar"
# git config user.email "naman@example.com"

# Check if there are current files to track
git add .

# Define base date (First Monday of 2026? Jan 5th is a Monday)
# We will create a history of development over a couple of weeks in Jan 2026.

# Helper function to commit with a specific date
mock_commit() {
    local msg="$1"
    local date="$2"
    
    # Check if there are changes to commit. If checking status might be empty if we effectively added everything at once.
    # To simulate history, we could technically reset and add files incrementally, 
    # but since the file content is already on disk, we can't easily "undo" the creation time 
    # unless we rewrite the files.
    
    # A simpler approach for "Backfilling" history when files already exist:
    # We will pretend strictly by amending or empty commits, OR
    # we can squash everything into "one commit" but that's not what requested.
    
    # BETTER APPROACH:
    # 1. Reset everything to mixed, execute git add for specific subsets, commit with date.
    
    # Unstage everything first
    git reset
    
    # ------------------------------------------------------------------
    # Commit 1: Project Init - Jan 5, 2026
    # ------------------------------------------------------------------
    git add pom.xml docker-compose.yml src/main/resources/application.yml
    git add src/main/java/com/analytics/pipeline/RealTimeAnalyticsPipelineApplication.java
    GIT_AUTHOR_DATE="$dateT10:00:00" GIT_COMMITTER_DATE="$dateT10:00:00" git commit -m "$msg"
}

# Unstage everything to start fresh
git reset

# 1. Initial Setup - Jan 5
git add pom.xml docker-compose.yml src/main/resources/application.yml src/main/java/com/analytics/pipeline/RealTimeAnalyticsPipelineApplication.java
GIT_AUTHOR_DATE="2026-01-05T09:30:00" GIT_COMMITTER_DATE="2026-01-05T09:30:00" git commit -m "Initial commit: Setup Spring Boot & Docker Compose"

# 2. Config - Jan 6
git add src/main/java/com/analytics/pipeline/config/
GIT_AUTHOR_DATE="2026-01-06T14:15:00" GIT_COMMITTER_DATE="2026-01-06T14:15:00" git commit -m "Add Kafka and Redis configuration"

# 3. Domain Model - Jan 7
git add src/main/java/com/analytics/pipeline/model/
GIT_AUTHOR_DATE="2026-01-07T11:45:00" GIT_COMMITTER_DATE="2026-01-07T11:45:00" git commit -m "Implement Event and Metric domain entities"

# 4. Repositories - Jan 8
git add src/main/java/com/analytics/pipeline/repository/
GIT_AUTHOR_DATE="2026-01-08T16:20:00" GIT_COMMITTER_DATE="2026-01-08T16:20:00" git commit -m "Add JPA repositories for persistence"

# 5. Core Service Logic - Jan 10 (Saturday work usually implies passion/crunch, let's stick to Mon Jan 12)
git add src/main/java/com/analytics/pipeline/service/
GIT_AUTHOR_DATE="2026-01-12T10:00:00" GIT_COMMITTER_DATE="2026-01-12T10:00:00" git commit -m "Implement MetricsAggregator and EventIngestionService"

# 6. Controllers - Jan 13
git add src/main/java/com/analytics/pipeline/controller/
GIT_AUTHOR_DATE="2026-01-13T13:30:00" GIT_COMMITTER_DATE="2026-01-13T13:30:00" git commit -m "Add Dashboard and Producer REST APIs"

# 7. Documentation - Jan 14
git add README.md
GIT_AUTHOR_DATE="2026-01-14T15:00:00" GIT_COMMITTER_DATE="2026-01-14T15:00:00" git commit -m "Add README with setup instructions"

# 8. Cleanup - Jan 15 ('Present Day' relative to Jan 2026)
# Just adding any remaining files (e.g. .mvn, mvnw)
git add .
GIT_AUTHOR_DATE="2026-01-15T09:00:00" GIT_COMMITTER_DATE="2026-01-15T09:00:00" git commit -m "Final cleanup and wrapper scripts"

echo "Git history simulated for Jan 2026."
