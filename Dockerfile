#syntax=docker/dockerfile:1
FROM eclipse-temurin:25-jre-alpine
RUN apk add --no-cache bash
RUN mkdir /app && chown 1000:100 /app
USER 1000
WORKDIR /app

COPY --chown=1000 --link docker /app

# Download Velocity
ADD --chown=1000 --checksum=sha256:4a0961a649e969fb900b34402d4433dc8dc6e76b17f3b0b8e6c6f984e421c7ea --link https://fill-data.papermc.io/v1/objects/4a0961a649e969fb900b34402d4433dc8dc6e76b17f3b0b8e6c6f984e421c7ea/velocity-4.4.0-1.jar /app/velocity.jar

# Run Server
EXPOSE 25565
CMD ["./start.sh"]
