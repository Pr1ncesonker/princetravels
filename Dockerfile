FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
RUN apt-get update && apt-get install -y --no-install-recommends xz-utils \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/princetravels
COPY princetravels-source.tar.xz.b64 /tmp/princetravels-source.tar.xz.b64
COPY princetravels-source-part-*.b64 /tmp/source-parts/
RUN cat /tmp/princetravels-source.tar.xz.b64 /tmp/source-parts/princetravels-source-part-*.b64 | base64 -d > /tmp/princetravels-source.tar.xz \
 && tar -xJf /tmp/princetravels-source.tar.xz -C /opt/princetravels \
 && rm -rf /tmp/source-parts /tmp/princetravels-source.tar.xz /tmp/princetravels-source.tar.xz.b64
WORKDIR /opt/princetravels/project
RUN pip install --no-cache-dir -r requirements.txt \
 && python manage.py collectstatic --no-input
EXPOSE 10000
CMD ["sh", "-c", "python manage.py migrate && python manage.py seed_demo_data && python manage.py bootstrap_admin && gunicorn config.wsgi:application --workers 2 --threads 4 --timeout 120 --bind 0.0.0.0:${PORT:-10000}"]
