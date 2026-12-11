##
## ghcr.io/cruglobal-ai/ab-relay
##
## This is our microservice for managing communications with our MCC relay server.
##
## Docker Commands:
## ---------------
## $ docker build -t ghcr.io/cruglobal-ai/ab-relay:develop .
## $ docker push ghcr.io/cruglobal-ai/ab-relay:develop
##

ARG BRANCH=master

FROM ghcr.io/cruglobal-ai/service-cli:${BRANCH}

WORKDIR /app

# Copy only the files npm needs first, so the install layer stays cached
# until the package files change. The source is copied after the install.
COPY package.json package-lock.json .npmrc ./

# Reproducible install from the lockfile
RUN npm ci && npm cache clean --force

COPY . /app

CMD [ "node", "--inspect=0.0.0.0:9229", "app.js" ]
