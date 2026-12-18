# Serves the Astro output as a static site.
# Production still ships via GitHub Pages (deploy.yml); this image is not used there yet.
# The build step (image.yml) runs `npm run build` before `docker build`,
# producing ./dist.
# Pinned by version and digest, so Dependabot proposes (and the routing test
# gates) base image bumps. Since nginx 1.31.7 the image is published as
# nginx/nginx-unprivileged; the old nginxinc/nginx-unprivileged name no longer
# gets updates. See https://github.com/nginxinc/docker-nginx-unprivileged#readme
FROM nginx/nginx-unprivileged:1.31.11-alpine@sha256:49e1d0154e09907c0042c8ac6c48b760c3f1a36d0859bbe29be7738134d794b8
# Serve Astro's directory-style URLs for both /path and /path/ as a direct 200
# (no redirect), so the container's internal :8080 never leaks into a Location
# header behind a reverse proxy. See nginx/default.conf.
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY dist/ /usr/share/nginx/html/
EXPOSE 8080
