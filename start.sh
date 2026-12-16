#!/bin/bash
chmod +x your-script.sh

./resend.sh

# Keep Koyeb's web health check happy on port 8000
python3 -m http.server 8000
