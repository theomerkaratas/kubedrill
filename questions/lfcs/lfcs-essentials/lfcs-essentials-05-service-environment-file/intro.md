Services can take their settings from an `EnvironmentFile=`. When the file is missing, the unit fails before the program starts, and `journalctl -u <unit>` says so.
