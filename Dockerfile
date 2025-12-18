# Dockerfile for Gita Vani Backend - Hugging Face Spaces Deployment
# This Dockerfile only runs the FastAPI server, not the React client

FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copy only the server directory contents
COPY server/requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy server application files
COPY server/app_new.py ./app_new.py
COPY server/auth.py ./auth.py
COPY server/database.py ./database.py
COPY server/models.py ./models.py
COPY server/add_to_pinecone.py ./add_to_pinecone.py
COPY server/gita.txt ./gita.txt

# Create a non-root user for security (required by HF Spaces)
RUN useradd -m -u 1000 user
USER user

# Set HOME for the user
ENV HOME=/home/user
ENV PATH=/home/user/.local/bin:$PATH

# Hugging Face Spaces uses port 7860 by default
EXPOSE 7860

# Health check
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:7860/')" || exit 1

# Run the FastAPI server
# HF Spaces expects the app to run on 0.0.0.0:7860
CMD ["uvicorn", "app_new:app", "--host", "0.0.0.0", "--port", "7860"]
