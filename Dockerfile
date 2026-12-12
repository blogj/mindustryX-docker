FROM eclipse-temurin:21
ENV MINDUSTRY_VERSION=2026.12.X39

RUN mkdir -p /app /data
ADD https://github.com/TinyLake/MindustryX/releases/download/v${MINDUSTRY_VERSION}/server-2026.12.X39.jar /app/server-2026.12.X39.jar

EXPOSE 6567/tcp 6567/udp
VOLUME [ "/data" ]
WORKDIR /data
ENTRYPOINT ["java", "-jar", "/app/server-2026.12.X39.jar"]
CMD [ "host" ]