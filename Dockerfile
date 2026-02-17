# Step 1: Use Ubuntu as the base OS
FROM ubuntu:latest

# Step 2: Update the system and install the dos2unix utility
RUN apt-get update && apt-get install -y dos2unix

# Step 3: Create and set the working directory inside the container
WORKDIR /app

# Step 4: Copy your local script into the container's /app folder
COPY calculator.sh /app/calculator.sh

# Step 5: Convert line endings to ensure Linux compatibility
RUN dos2unix /app/calculator.sh

# Step 6: Grant permission to execute the script
RUN chmod +x /app/calculator.sh

# Step 7: Tell the container what to do when it starts
CMD ["./calculator.sh"]
