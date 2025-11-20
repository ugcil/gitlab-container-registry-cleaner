FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package.json and yarn.lock before running install for better caching
COPY package.json yarn.lock ./

# Install dependencies
RUN yarn

# Copy the rest of the application code
COPY . .

# Build the project
RUN yarn build

# Set the entrypoint to execute the cleaner
ENTRYPOINT ["sh", "./gitlab-container-registry-cleaner"]
