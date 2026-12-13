FROM python:3.12-slim 
WORKDIR /app 
RUN apt-get update && \
   apt-get install -y curl jq libpq-dev && \
  rm -rf /var/lib/apt/lists/*
RUN useradd -m appgroup 
USER appuser
RUN python3 -m venv /opt/venv 
ENV PATH="/opt/venv/bin:$PATH" 
COPY requirements.txt . 
RUN pip install -r requirements.txt 
COPY  --chown=appuser:appuser app.py . 
RUN mkdir -p /app/logs && \ 
   chown appuser:appuser /app/log &&  \
   chmod 700 /app/logs 
user  appuser 
EXPOSE 5000
CMD ["python","app.py"]
   
   
