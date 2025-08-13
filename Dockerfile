# Dockerfile
FROM node:18-alpine

WORKDIR /app

# Copy .npmrc file for private packages (IMPORTANT!)
COPY .npmrc ./

# Copy package files
#COPY package*.json ./
COPY package.json yarn.lock ./

# Install dependencies
RUN yarn install

# Copy source code
COPY . .

# Build the app
#RUN yarn build
RUN yarn build --no-lint

# Expose port
EXPOSE 3000

# Start the application
CMD ["yarn", "start"]
