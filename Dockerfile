# Use Node.js LTS
FROM node:18

# Create app directory
WORKDIR /app

# Copy package.json first (for caching)
COPY package.json .

# Install dependencies
RUN npm install

# Copy the rest of the project
COPY . .

# Expose port
EXPOSE 3000

# Start app
CMD ["npm", "start"]

