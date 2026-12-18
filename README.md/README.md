# cmatrix-docker

A minimal, multi-stage Docker image for [cmatrix](https://github.com/abishekvashok/cmatrix) built from source as a static binary on Alpine Linux and packaged `FROM scratch`.

## Features

- **Ultra-lightweight:** Statically compiled with `musl` and `ncurses-static`, running in a `scratch` container with zero shell or OS overhead.
- **Direct CLI pass-through:** Configured with `ENTRYPOINT ["/cmatrix"]` so any flags passed to `docker run` go straight to `cmatrix`.

## Quick Start

### Run from Docker Hub
```bash
docker run --rm -it volzez/cmatrix
```

### Build Locally
```bash
git clone https://github.com/<YOUR_GITHUB_USERNAME>/cmatrix-docker.git
cd cmatrix-docker
docker build -t volzez/cmatrix .
```

## Usage & Options

Run with `-it` so `cmatrix` can render terminal graphics and respond to keyboard input (press **`q`** or **`Ctrl+C`** to exit):

```bash
# Classic movie style (bold + asynchronous scrolling)
docker run --rm -it volzez/cmatrix -ba

# Custom color (green, red, blue, white, yellow, cyan, magenta, black)
docker run --rm -it volzez/cmatrix -C red

# Rainbow mode
docker run --rm -it volzez/cmatrix -r

# Adjust scrolling speed (0 = fastest, 9 = slowest, default = 4)
docker run --rm -it volzez/cmatrix -u 2
```

### Common Flags

| Flag | Description |
| :--- | :--- |
| `-a` | Asynchronous scroll |
| `-b` | Bold characters on |
| `-B` | All bold characters (overrides `-b`) |
| `-C <color>` | Set matrix color (default: `green`) |
| `-r` | Rainbow mode |
| `-s` | "Screensaver" mode (exits on first keystroke) |
| `-u <delay>` | Screen update delay `0`–`9` (default: `4`) |
| `-h` | Show help and all available options |

## Credits

- Original `cmatrix` project by [Abishek V Ashok](https://github.com/abishekvashok/cmatrix) and Chris Allegretta.

