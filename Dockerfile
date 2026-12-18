#syntax=docker/dockerfile:1
FROM eclipse-temurin:25-jre-alpine
RUN apk add --no-cache bash
RUN mkdir /app && chown 1000:100 /app
USER 1000
WORKDIR /app

COPY --chown=1000 --link docker /app

# Download Velocity
ADD --chown=1000 --checksum=sha256:b42e65870c967e066c4ec464fcebfa115658facb676e0cce6077116b094e0b78 --link https://fill-data.papermc.io/v1/objects/b42e65870c967e066c4ec464fcebfa115658facb676e0cce6077116b094e0b78/velocity-4.4.1-1.jar /app/velocity.jar

# Run Server
EXPOSE 25565
CMD ["./start.sh"]
