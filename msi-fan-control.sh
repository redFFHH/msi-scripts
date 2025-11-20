#!/bin/bash

# Get current status
FAN_MODE=$(cat /sys/devices/platform/msi-ec/fan_mode)
FAN_SPEED=$(cat /sys/devices/platform/msi-ec/cpu/realtime_fan_speed)
CPU_TEMP=$(cat /sys/devices/platform/msi-ec/cpu/realtime_temperature)
COOLER_BOOST=$(cat /sys/devices/platform/msi-ec/cooler_boost)

echo "=== MSI Modern 14 Fan Control ==="
echo "CPU Temperature: ${CPU_TEMP}°C"
echo "Fan Speed: ${FAN_SPEED} RPM"
echo "Current Mode: ${FAN_MODE}"
echo "Cooler Boost: ${COOLER_BOOST}"

echo -e "\n🔄 Available Fan Modes:"
echo "1. Auto (Balanced) - ${FAN_MODE}"
echo "2. Silent (Quiet) - silent" 
echo "3. Advanced (Performance) - advanced"
echo "4. Cooler Boost ON (Max fans)"
echo "5. Cooler Boost OFF"

read -p "Choose option (1-5): " choice

case $choice in
    1)
        echo "auto" | sudo tee /sys/devices/platform/msi-ec/fan_mode
        echo "✅ Set to Auto mode (Balanced)"
        ;;
    2)
        echo "silent" | sudo tee /sys/devices/platform/msi-ec/fan_mode
        echo "✅ Set to Silent mode (Quiet)"
        ;;
    3)
        echo "advanced" | sudo tee /sys/devices/platform/msi-ec/fan_mode
        echo "✅ Set to Advanced mode (Performance)"
        ;;
    4)
        echo "1" | sudo tee /sys/devices/platform/msi-ec/cooler_boost
        echo "✅ Cooler Boost ON (Maximum cooling)"
        ;;
    5)
        echo "0" | sudo tee /sys/devices/platform/msi-ec/cooler_boost
        echo "✅ Cooler Boost OFF"
        ;;
    *)
        echo "❌ Invalid option"
        exit 1
        ;;
esac

# Show new status
echo -e "\n📊 New Status:"
echo "Fan Mode: $(cat /sys/devices/platform/msi-ec/fan_mode)"
echo "Cooler Boost: $(cat /sys/devices/platform/msi-ec/cooler_boost)"
