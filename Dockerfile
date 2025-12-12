FROM python:3.8-slim

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir -e . && \
pip install --no-cache-dir pytest pytest-cov "ruamel.yaml<1"

CMD ["pytest", "--cov", "yamale", "--cov-report", "term-missing", "yamale"]