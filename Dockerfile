
# Base Python image
FROM python:3.9-slim

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# Set working directory
WORKDIR /app

# Install application dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY service ./service

# Create a non-root user
RUN useradd --uid 1001 --create-home appuser \
    && chown -R 1001:0 /app \
    && chmod -R g=u /app

USER 1001

# Expose the application port
EXPOSE 8080

# Start the Accounts microservice
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "service:app"]
