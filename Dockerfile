FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY src/ src/
COPY driver.json .

# Config persistence (sony_audio_config.json)
ENV UC_CONFIG_HOME=/config
VOLUME /config

CMD ["python", "src/driver.py"]
