# Use an official OpenJDK 21 JRE image based on slim Debian Bullseye.
# This is the recommended choice for running Spring Boot applications in production,
# as it's optimized for runtime (JRE only) and provides a stable, relatively small base.
FROM openjdk:21-slim-bullseye

# Add metadata about the image's maintainer (optional but good practice).
# Replace "Your Name" and "your_email@example.com" with your actual details.
LABEL maintainer="Kundan Lal"

# Define a build-time argument for the JAR file path.
# This makes the Dockerfile reusable if your JAR file name changes.
# By default, it looks for any single .jar file in the 'target/' directory.
# You can override this during the 'docker build' command using --build-arg.
ARG JAR_FILE=./target/HotelMgmtSystemK8-0.0.2.jar

# Set the working directory inside the container.
# All subsequent commands in this Dockerfile will be executed relative to /app.
WORKDIR /hotel

# Copy the pre-built Spring Boot JAR file into the container.
# The ${JAR_FILE} variable will be replaced with the actual path (e.g., target/my-app-0.0.1-SNAPSHOT.jar).
# It's then renamed to 'hotel.jar' inside the container for simplicity and consistency.
COPY ${JAR_FILE} hotel.jar

# Expose the port your Spring Boot application listens on.
# The default port for Spring Boot is 8080. This tells Docker that the container
# expects to receive traffic on this port.
EXPOSE 8080

# Define the command that will be executed when a container is started from this image.
# This command runs your Spring Boot application using the Java Runtime Environment.
ENTRYPOINT ["java", "-jar", "hotel.jar"]