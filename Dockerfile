# 基于官方推荐的Playwright Python镜像，它包含了运行浏览器所需的底层依赖
FROM mcr.microsoft.com/playwright/python:v1.40.0-jammy

# 设置工作目录
WORKDIR /app

# 拷贝项目文件到工作目录
COPY . /app/

# 只安装核心的依赖文件，避免多文件读取错误引发构建失败
RUN pip install --no-cache-dir -r requirements.txt

# 为了确保安全，再次安装 playwright 浏览器内核（默认Chromium）
RUN playwright install chromium

# 暴露 Flask 的 5009 端口
EXPOSE 5009

# 启动 Web 服务 (替换为 Gunicorn + Eventlet 工业级高并发部署)
CMD ["gunicorn", "--worker-class", "eventlet", "-w", "1", "--bind", "0.0.0.0:5009", "web_app:app"]