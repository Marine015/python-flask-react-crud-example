FROM python:3.9-slim
WORKDIR /srv
COPY . /srv/app
WORKDIR /srv/app
RUN pip install --no-cache-dir pipenv && \
    if [ -f requirements.txt ]; then pip install -r requirements.txt; \
    else pipenv install --system --skip-lock; fi
WORKDIR /srv
EXPOSE 5000
ENV FLASK_RUN_HOST=0.0.0.0
CMD ["python","-m","app"]
