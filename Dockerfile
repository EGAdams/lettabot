FROM node:20-slim
LABEL archive.note="lettabot (EGAdams fork of letta-ai/lettabot) - node bot. node_modules excluded via .dockerignore; best-effort npm install."
WORKDIR /project
COPY . /project
RUN npm install || echo "npm install failed/partial - source archived regardless"
CMD ["bash"]
