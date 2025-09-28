https://www.freecodecamp.org/news/dotfiles-what-is-a-dot-file-and-how-to-create-it-in-mac-and-linux/
https://www.bowmanjd.com/dotfiles/dotfiles-2-bare-repo/
https://www.bowmanjd.com/dotfiles/dotfiles-2-bare-repo/

**install neovim from appimage**
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
sudo chmod +x nvim.appimage
sudo mv nvim.appimage /usr/local/bin/nvim

### Zsh Configuration Files:

1. **Zshenv (zshenv):**
   - Location: `/etc/zsh/zshenv`
   - Purpose: Always sourced first. Sets the `ZDOTDIR` variable to specify the directory where Zsh should look for configuration files.

      ```bash
      # Open zshenv configuration file
      sudo nano /etc/zsh/zshenv

      # Insert at the bottom
      if [[ -z $XDG_CONFIG_HOME ]]; then
          XDG_CONFIG_HOME=$HOME/.config
      fi

      if [[ -d $XDG_CONFIG_HOME/zsh ]]; then
          ZDOTDIR=$XDG_CONFIG_HOME/zsh
      fi
      ```

2. **Zshrc (zshrc):**
   - Location: `$ZDOTDIR/zshrc` (customized to `$XDG_CONFIG_HOME/zsh/zshrc` if configured as above)
   - Purpose: For interactive shells. Sets options, aliases, and sources configuration files.

      ```bash
      # Open zshrc configuration file
      nano $ZDOTDIR/zshrc
      # or nano $XDG_CONFIG_HOME/zsh/zshrc if configured

      # Configure as needed
      ```

3. **Zprofile (zprofile):**
   - Location: `$ZDOTDIR/zprofile` (customized to `$XDG_CONFIG_HOME/zsh/zprofile` if configured as above)
   - Purpose: For login shell. Add profile-specific settings if necessary.

      ```bash
      # Open zprofile configuration file
      nano $ZDOTDIR/zprofile
      # or nano $XDG_CONFIG_HOME/zsh/zprofile if configured

      # Add profile-specific settings if needed
      ```

4. **Zlogin (zlogin):**
   - Location: `$ZDOTDIR/zlogin` (customized to `$XDG_CONFIG_HOME/zsh/zlogin` if configured as above)
   - Purpose: Sourced after zshrc. Can include additional settings for the login shell.

      ```bash
      # Open zlogin configuration file
      nano $ZDOTDIR/zlogin
      # or nano $XDG_CONFIG_HOME/zsh/zlogin if configured

      # Add additional login shell settings if needed
      ```

5. **Zlogout (zlogout):**
   - Location: `$ZDOTDIR/zlogout` (customized to `$XDG_CONFIG_HOME/zsh/zlogout` if configured as above)
   - Purpose: Last file sourced. Clears the terminal and resets configurations.

      ```bash
      # Open zlogout configuration file
      nano $ZDOTDIR/zlogout
      # or nano $XDG_CONFIG_HOME/zsh/zlogout if configured

      # Add logout-specific settings if needed
      ```

### Configuring Zsh Theme:

To use the Powerlevel10k theme:

1. Install Powerlevel10k:

   ```bash
   git clone --depth=1 https://github.com/romkatv/powerlevel10k.git $ZSH_CUSTOM/themes/powerlevel10k
   ```

2. Configure Zsh to use Powerlevel10k:

   ```bash
   # Open zshrc configuration file
   nano $ZDOTDIR/zshrc
   # or nano $XDG_CONFIG_HOME/zsh/zshrc if configured

   # Add or modify Zsh theme setting
   ZSH_THEME="powerlevel10k/powerlevel10k"
   ```

3. Save the changes and restart your terminal.

Now, your Zsh configuration is set up with the specified files, and the Powerlevel10k theme is applied to enhance the prompt appearance.
