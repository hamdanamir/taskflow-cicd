# ── TaskFlow Dockerfile ──────────────────────────────────────────
# Uses nginx:alpine to serve the static HTML/CSS pages.
# Built by the CI pipeline and pushed to Docker Hub.
# Deployed to Render via the CD pipeline.
# ─────────────────────────────────────────────────────────────────

FROM nginx:alpine

# Remove the default nginx welcome page
RUN rm -rf /usr/share/nginx/html/*

# Copy all TaskFlow static files into the nginx web root
COPY . /usr/share/nginx/html

# nginx listens on port 80 by default
EXPOSE 80

# Start nginx in the foreground (required for Docker)
CMD ["nginx", "-g", "daemon off;"]
