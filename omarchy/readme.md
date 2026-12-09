## apply omarchy shell config changes

Once you change shell.json, the updates are loaded immediately, no need execute any special command to apply changes.

```sh
# check whether your modified shell.json is valid
# If this produces no output, the JSON syntax is valid.
jq empty ~/.config/omarchy/shell.json
```

## networking

- Turn off Wifi: `nmcli radio wifi off`
- Turn on Wifi: `nmcli radio wifi on`

## remove packages

- open menu -> remove -> package -> omarchy-nvim

## install packages

- open menu -> install -> package -> vim
