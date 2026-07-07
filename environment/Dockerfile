# Use a specific, pinned image version for reproducibility
FROM python:3.12-slim-bookworm

# Install required testing tools
RUN pip install --no-cache-dir pytest==8.4.1 pytest-json-ctrf==0.3.5

# Create the working directory
WORKDIR /app

# Copy the access log for the agent to analyze
COPY access.log /app/access.log

# Ensure the directory is fully writable by the agent
RUN chmod 777 /app

# Set permissions for the directory where the verifier will run
RUN mkdir -p /logs/verifier && chmod 777 /logs/verifier