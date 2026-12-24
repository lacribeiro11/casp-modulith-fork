FROM eclipse-temurin:25

# Install curl because the container healthcheck uses it.
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --system app \
    && useradd --system --gid app --uid 1001 app

COPY --chown=app:app ./target/adminV2.jar /app.jar

USER app

ENTRYPOINT ["java", "-jar", "/app.jar"]
