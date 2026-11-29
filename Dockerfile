# Lightweight Python container for vmsim server
FROM python:3.11-slim

WORKDIR /app

# Copy the vmsim package
COPY vmsim_v2 /app/vmsim_v2

# Set Python path
ENV PYTHONPATH="/app/vmsim_v2"
ENV HOST="0.0.0.0"
ENV PORT=8765

EXPOSE 8765

# Run the lightweight simulation engine server
CMD ["python", "-m", "vmsim", "serve", "--host", "0.0.0.0", "--port", "8765"]
