FROM python:3.12-slim
WORKDIR /tmp
COPY AwardSONGON-Prime-Infini-deploy.zip /tmp/site.zip
RUN python -c "import zipfile; zipfile.ZipFile('/tmp/site.zip').extractall('/app')"
WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
RUN mkdir -p data static/uploads/candidates static/uploads/categories static/uploads/sponsors static/uploads/branding
EXPOSE 8000
CMD ["sh", "-c", "python scripts/seed.py && uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}"]