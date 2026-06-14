FROM node:20

# Set working directory
WORKDIR /app

# Copy package files first for better Docker layer caching
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application source
COPY . .

# Set environment
ENV NODE_ENV=production

# Railway provides PORT automatically
EXPOSE 7000

# Start the application
CMD ["node", "server.js", "app.js"]