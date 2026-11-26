FROM python:3.12-alpine3.24

WORKDIR /app

COPY requirements.txt ./
RUN apk upgrade --no-cache \
    && python -m pip install --no-cache-dir --only-binary=:all: -r requirements.txt \
    && python -m pip uninstall -y pip

COPY main.py ./

USER 10001:10001
EXPOSE 4000
CMD ["python", "main.py"]
