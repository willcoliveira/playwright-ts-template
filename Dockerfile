# The tag MUST match the installed @playwright/test version (CI checks it):
# the image already contains the matching browsers, so no `playwright install`.
# The digest pins the multi-arch (OCI index) manifest behind the tag; Dependabot updates both.
FROM mcr.microsoft.com/playwright:v1.66.1-noble@sha256:6e51ecafc37cbc4a35e851b5610767561f89e7f0de7d2e91032b74a24f854199

ENV CI=1
# WORKDIR creates /app as root; hand it to the unprivileged user the image
# ships with so `npm ci` can create node_modules and tests can write reports.
WORKDIR /app
RUN chown pwuser:pwuser /app

COPY --chown=pwuser:pwuser package*.json ./
USER pwuser
RUN npm ci --ignore-scripts

COPY --chown=pwuser:pwuser . .

CMD ["npx", "playwright", "test"]
