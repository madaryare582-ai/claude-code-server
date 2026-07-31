FROM codercom/code-server:latest

USER root

RUN apt-get update && \
    apt-get install -y curl git ca-certificates && \
    curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs

RUN npm install -g @anthropic-ai/claude-code

USER coder
WORKDIR /home/coder
