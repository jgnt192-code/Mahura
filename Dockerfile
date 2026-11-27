FROM node:20-bookworm

RUN apt-get update && apt-get install -y \
    ffmpeg \
    git \
    python3 \
    make \
    g++ \
    build-essential \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package*.json ./

RUN git --version && npm install --omit=dev --no-audit --no-fund

COPY . .

EXPOSE 5000

CMD ["npm", "start"]
