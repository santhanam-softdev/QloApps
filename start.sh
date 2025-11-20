#!/bin/bash

# QloApps Start Script

echo "Starting QloApps..."

# Check and start MySQL
echo "Checking MySQL status..."
if brew services list | grep -q "mysql@8.0.*started"; then
    echo "✅ MySQL is already running"
else
    echo "Starting MySQL..."
    brew services start mysql@8.0
    
    # Wait for MySQL to be ready
    echo "Waiting for MySQL to be ready..."
    for i in {1..10}; do
        if /usr/local/opt/mysql@8.0/bin/mysql -uroot -e "SELECT 1;" >/dev/null 2>&1; then
            echo "✅ MySQL is ready"
            break
        fi
        sleep 1
    done
fi

# Check if PHP server is already running
if printf 'Sandy@246150\n' | sudo -S lsof -nP -iTCP:80 -sTCP:LISTEN >/dev/null 2>&1; then
    echo "⚠️  PHP server is already running on port 80"
    echo "Stopping existing server..."
    printf 'Sandy@246150\n' | sudo -S pkill -f "php -S 127.0.0.1:80"
    sleep 1
fi

# Start PHP development server
echo "Starting PHP development server on port 80..."
cd /Users/sandy/Documents/Work/QloApps
printf 'Sandy@246150\n' | sudo -S /usr/local/opt/php@8.1/bin/php -S 127.0.0.1:80 -t /Users/sandy/Documents/Work/QloApps &

echo ""
echo "✅ QloApps is starting..."
echo "🌐 Front Office: http://127.0.0.1/"
echo "🔐 Back Office: http://127.0.0.1/admin"
echo "📧 Admin Email: admin@example.com"
echo "🔑 Admin Password: Admin123!"
echo ""
echo "✅ QloApps is now running!"
echo ""
echo "Press Ctrl+C to stop the server"
