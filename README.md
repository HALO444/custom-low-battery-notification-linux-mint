# Custom Low Battery Notification for Linux Mint

A lightweight bash script that monitors your laptop's battery level and sends a critical, custom desktop notification when the battery drops below 25% while discharging.

## Features
* **Continuous Monitoring:** Checks battery capacity and charging status every 30 seconds.
* **Smart Triggering:** Only alerts you when the charger is unplugged (`Discharging`) and the battery is under 25%.
* **Critical Desktop Alerts:** Uses `notify-send` with critical urgency so the notification stays visible until you plug in your charger.

## Prerequisites
* **Linux Mint** (or any Ubuntu/Debian-based distro)
* `libnotify-bin` (usually pre-installed on Linux Mint; provides the `notify-send` command)

To verify or install `libnotify-bin`, run:
```bash
sudo apt update && sudo apt install libnotify-bin
```

## Installation & Setup

1. **Clone or download the repository:**
   ```bash
   git clone https://github.com
   cd custom-low-battery-notification-linux-mint
   ```

2. **Make the script executable:**
   ```bash
   chmod +x battery_low_P3pe-g.sh
   ```

3. **Test the script:**
   Run it manually in your terminal to ensure there are no path errors:
   ```bash
   ./battery_low_P3pe-g.sh
   ```
   *(Note: Some laptops label their battery as `BAT1` instead of `BAT0`. Check `/sys/class/power_supply/` and update the script paths if needed.)*

## Run Automatically on Startup

To have the script run silently in the background every time you log in to Linux Mint:

1. Open the **Menu** and search for **Startup Applications**.
2. Click the **+** (Add) button at the bottom and select **Custom command**.
3. Fill in the details:
   * **Name:** Low Battery Notifier
   * **Command:** `/full/path/to/battery_low_P3pe-g.sh`
   * **Startup Delay:** `10` (seconds)
4. Click **Add**.

## Customization

Open `battery_low_P3pe-g.sh` in any text editor to tweak the behavior:
* **Battery Threshold:** Change `-lt 25` to your preferred percentage.
* **Notification Message:** Edit the strings inside the `notify-send` command.
* **Check Interval:** Adjust `sleep 30` to change how many seconds the script waits between checks.

## License
This project is open-source and available under the [MIT License](LICENSE).
