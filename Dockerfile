FROM python:3.12-slim 
WORKDIR /app 
COPY src src/app.src
RUN apt-get update && \
   apt-get install -y curl jq libpq-dev && \
  rm -rf /var/lib/apt/lists/*
RUN useradd -m appuser
RUN python3 -m venv /opt/venv 
ENV PATH="/opt/venv/bin:$PATH" 
COPY requirements.txt . 
RUN pip install -r requirements.txt 
COPY  --chown=appuser:appuser app.py . 
RUN  set -x && \ 
   mkdir -p /app/logs && \ 
   chown appuser:appuser /app/logs &&  \
   chmod 700 /app/logs 
   
user  appuser 
EXPOSE 5000
CMD ["python","app.py"]
   
   
