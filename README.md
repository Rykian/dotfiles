# dotfiles

Fish shell setup for macOS.

## Install

```sh
git clone https://github.com/Rykian/dotfiles ~/git/dotfiles && ~/git/dotfiles/install.sh
```

Safe to re-run. It installs Homebrew and the `Brewfile`, links the fish config into `~/.config/fish`, installs the fisher plugins and makes fish the default shell.

## After install: allow notifications

`notify-done.fish` notifies when a command over 5s ends while another app is in front. It goes through `terminal-notifier`, which macOS blocks until you allow it (until then it falls back to a plain `osascript` notification):

1. Launch it once as an app, so macOS registers it:
   ```sh
   open -a /opt/homebrew/opt/terminal-notifier/terminal-notifier.app --args -message test
   ```
2. In System Settings → Notifications → terminal-notifier, turn on notifications and pick **Banners**.
3. Check: `terminal-notifier -diagnose` should end with `No problems found.`
