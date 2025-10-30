FROM ubuntu:latest

# Create a volume to store application data
VOLUME ["/app/data"]

# Create the directory that will be used as volume
RUN mkdir -p /app/data

WORKDIR /app

# Example: Copy a simple application
# COPY . /app

CMD ["bash"]