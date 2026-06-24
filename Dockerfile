# Step 1: Use an official Node.js runtime as a parent image
FROM node:22-alpine

# Step 2: Set the working directory inside the container
WORKDIR /usr/src/app

# Step 3: Copy package files and install dependencies
COPY package*.json ./
RUN npm install --only=production

# Step 4: Copy the rest of the application code
COPY index.js .

# Step 5: Expose the port the app runs on
EXPOSE 3000

# Step 6: Define the command to run your app
CMD [ "npm", "start" ]