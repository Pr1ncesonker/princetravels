FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /opt/princetravels
COPY princetravels-source.tar.xz.b64 /tmp/princetravels-source.tar.xz.b64
RUN python -c "import base64,io,tarfile,pathlib; b=base64.b64decode(pathlib.Path('/tmp/princetravels-source.tar.xz.b64').read_bytes()); tarfile.open(fileobj=io.BytesIO(b), mode='r:xz').extractall('/opt/princetravels')" \
 && rm /tmp/princetravels-source.tar.xz.b64
WORKDIR /opt/princetravels/project
RUN pip install --no-cache-dir -r requirements.txt \
 && python manage.py collectstatic --no-input
EXPOSE 10000
CMD ["sh", "-c", "python manage.py migrate && python manage.py seed_demo_data && python manage.py bootstrap_admin && gunicorn config.wsgi:application --workers 2 --threads 4 --timeout 120 --bind 0.0.0.0:${PORT:-10000}"]
