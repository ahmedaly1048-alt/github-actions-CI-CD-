# 1. Use an official Node.js runtime as a parent image
# 'alpine' is a tiny Linux distribution, perfect for keeping images small
FROM node:20-alpine

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy package.json and package-lock.json first
# This allows Docker to cache your dependencies layer
COPY package*.json ./

# 4. Install dependencies
# 'npm ci' is faster and more reliable for automated environments
RUN npm ci --only=production

# 5. Copy the rest of your application code
COPY . .

# 6. Expose the port your app runs on
EXPOSE 3000

# 7. Define the command to run your app
CMD [ "node", "index.js" ]