# Wi-Fi Profiles Backup / Restore

Portable BAT script for backing up and restoring saved Wi-Fi profiles on Windows 10/11.

## Features

- Export saved Wi-Fi profiles to XML
- Restore Wi-Fi profiles from XML
- Works without installing third-party software
- Uses built-in Windows `netsh wlan`
- Simple menu interface
- Portable: keep the BAT file and backup folder together

## Security Warning

Exported XML files may contain Wi-Fi passwords in plain text.

Do not commit the `wifi_profiles` folder.
Do not upload real XML backup files to GitHub.
Do not share exported XML files with other people.
