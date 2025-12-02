# Use a lightweight OpenJDK image
FROM eclipse-temurin:17-jdk-jammy

# Set working directory inside container
WORKDIR /app

# Copy fat jar and config folder
COPY target/Main-1.0.0-fat.jar ./Main.jar
COPY config ./config

# Expose the port your app listens on
EXPOSE 9876

# Set the entrypoint
ENTRYPOINT ["java", "-jar", "Main.jar"]
