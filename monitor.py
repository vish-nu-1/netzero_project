import os
import requests

# Check nginx status
status = os.system("systemctl is-active --quiet nginx")

if status != 0:
    # Restart nginx
    os.system("sudo systemctl restart nginx")

    # Send Discord notification
    webhook_url = "https://discord.com/api/webhooks/1495123185220456498/NIV6BEmhfxAUkAxFH3t2HdC6scV5t28lfsOWHrgd6SeeLp4Cs821_YdshN6kDCxzh3aL"

    data = {
        "content": "⚠️ Nginx was DOWN and has been restarted automatically on your server."
    }

    requests.post(webhook_url, json=data)

    print("Nginx was down. Restarted and notification sent.")
else:
    print("Nginx is running fine.")
