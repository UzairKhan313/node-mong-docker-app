FROM node:18

# Set working directory
WORKDIR /nodeapp

ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PSD=qwerty

# Copy package files first (important for Docker cache)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the app
COPY . .

# Start the app
CMD ["node", "server.js"]
