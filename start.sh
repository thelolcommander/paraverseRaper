#!/bin/bash
chmod +x your-script.sh

# Run your script continuously in the background
while true; do
  ./resend.sh
  sleep 5
done &

# Keep Koyeb's web health check happy on port 8000
python3 -m http.server 8000
