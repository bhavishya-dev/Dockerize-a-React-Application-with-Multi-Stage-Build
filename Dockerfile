# ============================================================
# 🚀 Dockerfile: Multi-Stage Build for React Application
# ============================================================

# ---------- Stage 1: Build React App ----------
FROM node:18 AS build

# Set working directory
WORKDIR /app

# Create a new React app inside container
RUN npx create-react-app my-react-app

# Move into project directory
WORKDIR /app/my-react-app

# Overwrite default App.js with a custom one
RUN echo "import React from 'react';\
\n\
\nfunction App() {\
\n  return (\
\n    <div style={{ textAlign: 'center', marginTop: '60px' }}>\
\n      <h1>🚀 React App Dockerized Successfully!</h1>\
\n      <p>This app is built in a multi-stage Docker build and served with Nginx.</p>\
\n    </div>\
\n  );\
\n}\
\n\
\nexport default App;" > src/App.js

# Optional: Clean existing build cache and node_modules
RUN rm -rf build node_modules

# Install dependencies and build production files
RUN npm install && npm run build

# ---------- Stage 2: Serve with Nginx ----------
FROM nginx:alpine

# Copy build output from previous stage to Nginx directory
COPY --from=build /app/my-react-app/build /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx server
CMD ["nginx", "-g", "daemon off;"]
