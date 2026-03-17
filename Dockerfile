FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Next.js 預設跑在 3000
EXPOSE 3000
# 使用 next start 啟動伺服器
CMD ["npm", "run", "start"]