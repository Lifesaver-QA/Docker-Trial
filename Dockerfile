# Use the official Node.js 20 image based on Alpine Linux for a lightweight container
FROM node:20-alpine

# Create a non-root user and group to run the application for better security
RUN addgroup -S app && adduser -S -G app app

# Switch to the non-root user
USER app

# Set the working directory inside the container
WORKDIR /app

# Copy all files from the current directory to the working directory in the container
COPY package*.json ./

# go to root to install dependencies
USER root


RUN chown -R app:app .


USER app

RUN npm install

COPY . . 

EXPOSE 5173

CMD npm run dev