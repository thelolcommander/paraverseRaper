#!/bin/bash
chmod +x resend.sh

# Run resend.sh in the background (& is required)
./resend.sh &

# Keep Koyeb's web health check happy on port 8000
python3 -m http.server 8000
