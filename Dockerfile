FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# 安裝一個輕量的靜態檔案伺服器
RUN npm install -g serve

# 讓 serve 運行 build 出來的資料夾，監聽 3000 埠
EXPOSE 3000
CMD ["serve", "-s", "dist", "-l", "3000"]