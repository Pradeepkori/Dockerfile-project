# Use a small Node LTS image
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Copy package manifests and install dependencies first (cache layer)
COPY package*.json ./
RUN npm install --production

# Copy app source
COPY . .

# Expose the correct port
EXPOSE 5050

# Start command
CMD ["node", "server.js"]
