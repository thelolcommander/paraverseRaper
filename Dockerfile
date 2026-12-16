FROM python:3.11-slim

RUN apt-get update && apt-get install -y curl bash && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .
RUN chmod +x start.sh resend.sh

EXPOSE 8000
CMD ["./start.sh"]
