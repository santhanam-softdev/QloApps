#!/bin/bash

# QloApps Stop Script

echo "Stopping QloApps..."

# Stop PHP development server
if printf 'Sandy@246150\n' | sudo -S lsof -nP -iTCP:80 -sTCP:LISTEN >/dev/null 2>&1; then
    echo "Stopping PHP server on port 80..."
    printf 'Sandy@246150\n' | sudo -S pkill -f "php -S 127.0.0.1:80"
    sleep 1
    echo "✅ PHP server stopped"
else
    echo "⚠️  PHP server is not running on port 80"
fi

echo ""
echo "✅ QloApps has been stopped!"
