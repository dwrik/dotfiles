
# macbook setup

instructions to setup a new macbook

## dotfiles

- [ ] clone [dotfiles](https://github.com/dwrik/dotfiles)

## adblocker

- [ ] setup adguard private dns

## setup homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## general settings
- [ ] turn keyboard brightness all the way down
- [ ] increase key repeat rate & decrease delay (set both sliders to max)
- [ ] enable natural scrolling
- [ ] clean up the dock
```
finder, browser, terminal, ide, slack, zoom, spotify | downloads, trash
```

## keymaps

- [ ] press globe key to do nothing
- [ ] map caps to globe key (will be used for caps + hjkl movement)
- [ ] switch to left/right workspace using option+shift+h/l
- [ ] switch to desktop 1..9 using option+n

## show in control center

- [ ] music recognization (small)
- [ ] keyboard brightness (large)
- [ ] shrink display, sound

## spotlight

- [ ] disable all categories except apps, calculator

## safari / chrome

- [ ] dark reader

## keyboard

- [ ] enable press and hold to repeat
```bash
defaults write -g ApplePressAndHoldEnabled -bool false
```
- [ ] keys not repeating in intellij
```bash
defaults write com.jetbrains.intellij ApplePressAndHoldEnabled -bool false
```
- [ ] custom key bindings (refer skhdrc)

## packages

```bash
brew install iterm2 amethyst aria2 bat fzf koekeishiya/formulae/skhd logi-options+ monitorcontrol fastfetch neovim powerlevel10k ripgrep tree vlc yazi zsh-completions zsh-syntax-highlighting bash font-jetbrains-mono-nerd-font
```
- [ ] grant full disk access to iterm2
- [ ] skhd --start-service
- [ ] install java using sdkman
```bash
curl -s "https://get.sdkman.io" | bash
```
## mouse

- [ ] setup logi-options+ to use natural scrolling for mouse

## git setup

```bash
git config --global user.name "Wrik Das"
git config --global user.email wrikdas22@gmail.com
```

## file manager

- [ ] follow instructions in yazi `init.lua` file

## text editor

- [ ] run `:PlugInstall` from inside nvim

