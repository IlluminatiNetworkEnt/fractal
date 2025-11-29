# ─────── Ultra-light: only 6 MB final image ───────
FROM nginx:alpine

# Remove default nginx page
RUN rm -rf /usr/share/nginx/html/*

# Copy your fractal visualizer (must be named index.html)
COPY index.html /usr/share/nginx/html/index.html

# Optional: nice 404 page if someone types wrong URL
COPY index.html /usr/share/nginx/html/404.html

# Expose port 80
EXPOSE 80

# nginx runs automatically – no CMD needed
