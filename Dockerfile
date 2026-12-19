FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt && \
    rm -rf /root/.cache/pip

COPY . .

ENV APP_VERSION=1.0
ENV PORT=5000

EXPOSE 5000

CMD ["python", "application.py"]
