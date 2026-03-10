# Use Node.js base image
FROM node:20-bookworm-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install yt-dlp
RUN curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp \
    && chmod a+rx /usr/local/bin/yt-dlp

# Set working directory
WORKDIR /app

# Copy EVERYTHING from your repo to the container
COPY . .

# Install dependencies
RUN npm install
RUN npm install --prefix client
RUN npm install --prefix server

# Build the client
RUN npm run build --prefix client

# Expose the port
EXPOSE 5000

# Set Environment Variables
ENV PORT=5000
ENV NODE_ENV=production

# Start the server (pointing to the correct file)
CMD ["node", "server/server.js"]
