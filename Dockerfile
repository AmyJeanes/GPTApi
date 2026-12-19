FROM python:3.15@sha256:8592c9bbf1784fcd1527a9da79da79ee3cb292f691f680405ba70839f0f996f0

WORKDIR /app

COPY requirements.txt requirements.txt
COPY install.sh install.sh

RUN chmod +x install.sh && ./install.sh

COPY . .

EXPOSE 80
ENTRYPOINT [ "gunicorn", "app", "--timeout", "60", "--bind", "0.0.0.0:80" ]