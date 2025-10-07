# Use a lightweight Node image
FROM node:13-alpine

# Set environment variables
ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PASSWORD=password

# Set working directory inside container
WORKDIR /home/app/app

# Copy package.json and package-lock.json from app folder
COPY app/package*.json ./

# Install dependencies (express, etc.)
RUN npm install

# Copy all app files (server.js, images, etc.)
COPY app/ ./

# Expose the port your app listens on
EXPOSE 3000

# Start the Node server
CMD ["node", "server.js"]
