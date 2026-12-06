FROM python:3.15@sha256:011aa1ec1331c5ebb4a68eb52c64fe5c8d086f3cd7c2b3ea059cf73e17a7a054

WORKDIR /app

COPY requirements.txt requirements.txt
COPY install.sh install.sh

RUN chmod +x install.sh && ./install.sh

COPY . .

EXPOSE 80
ENTRYPOINT [ "gunicorn", "app", "--timeout", "60", "--bind", "0.0.0.0:80" ]