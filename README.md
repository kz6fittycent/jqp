# jqp snap

[![jqp](https://snapcraft.io/jqp/badge.svg)](https://snapcraft.io/jqp)

Snap packaging for [jqp](https://github.com/noahgorstein/jqp) by Noah Gorstein: a TUI playground for exploring [jq](https://jqlang.org). This repo only holds the snap. The snap is built from upstream's newest release and published straight to `latest/stable` for amd64, arm64, armhf, ppc64el and s390x (the last three cross-compiled on amd64).

![jqp running a query](store/screenshots/1-filter.png)

## Install

```bash
sudo snap install jqp
```

## Use

```bash
jqp -f data.json                              # open a file, then type a query
jqp -f data.json '.items[] | select(.ok)'     # start with a query
curl -s https://api.example.com/x | jqp       # JSON or NDJSON on stdin
jqp -t dracula -f data.json                   # pick a theme
```

Keys: <kbd>enter</kbd> runs the query, <kbd>tab</kbd> switches section, <kbd>ctrl+y</kbd> copies the query, <kbd>ctrl+t</kbd> hides the input panel, <kbd>ctrl+s</kbd> saves the output. Themes and settings go in `~/.jqp.yaml` (see [upstream's README](https://github.com/noahgorstein/jqp#configuration)).

## Notes

- Strict confinement: `jqp` can read files in your home folder (not hidden top-level folders) and anything piped into it. Saved output lands in the folder you started it from.
- A rebuild runs every Monday, so new upstream releases show up within a week.

## Issues

Snap problems go [here](https://github.com/kz6fittycent/jqp/issues). Bugs in jqp itself go [upstream](https://github.com/noahgorstein/jqp/issues).

## Store assets

`store/` holds the listing art: `icon.svg`/`icon.png` (original art, 512×512), `banner.png` (2160×720, from `banner.py` and a crop of screenshot 1) and four screenshots in `store/screenshots/` (real xterm under Xvfb, see `shoot.sh`; the demo files are in `store/demo/`). They're uploaded by hand on the snapcraft.io Listing page.

## License

jqp is [MIT](LICENSE), and so is this packaging.
