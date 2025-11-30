FROM ubuntu:22.04

# Install build tools and dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    libhdf5-dev\
    libopenblas-dev \
    liblapack-dev \
    libx11-dev \
    libgtk-3-dev \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory and copy files
WORKDIR /app
COPY requirements.txt .

# Install Python dependencies
RUN pip install --upgrade pip 

RUN pip3 install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Specify the command to run your application
CMD ["python", "ocr.py"]
