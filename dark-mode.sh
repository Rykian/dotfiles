#!/usr/bin/env bash
osascript -l JavaScript -e "Application('System Events').appearancePreferences.darkMode = $1"
