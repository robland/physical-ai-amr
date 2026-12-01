# Installation

## Prerequisites

| Component | Version tested |
|---|---|
| Windows | 11 (build 26300) |
| WSL | 2.3.26 with WSLg |
| Ubuntu (WSL) | 24.04 LTS |
| Docker Desktop | 27.4 with WSL integration enabled for Ubuntu |
| Disk | ~6 GB for the image |

Check from Ubuntu:

```bash
docker version          # client and Docker Desktop server must both answer
ls -l /dev/dxg          # WSL GPU device
echo $DISPLAY $WAYLAND_DISPLAY
```

## Build and run

```bash
scripts/build.sh
scripts/start.sh
scripts/test_environment.sh
```

## Troubleshooting

**Software rendering (`llvmpipe`) instead of GPU**
`glxinfo -B` shows `llvmpipe` even though `/dev/dxg` and `/usr/lib/wsl/lib` are mounted.
Mesa must be told to use its D3D12 driver — already set in `docker/compose.yaml`:

```yaml
- LD_LIBRARY_PATH=/usr/lib/wsl/lib
- GALLIUM_DRIVER=d3d12
- MESA_D3D12_DEFAULT_ADAPTER_NAME=Intel
```

For another GPU vendor, adjust the adapter name. If GPU rendering fails, uncomment
`LIBGL_ALWAYS_SOFTWARE=1` to fall back to software rendering.

**`git push`: Authentication failed**
GitHub no longer accepts account passwords over HTTPS. Use an SSH key
(`ssh-keygen -t ed25519`, add it in GitHub → Settings → SSH keys, then
`git remote set-url origin git@github.com:<user>/physical-ai-amr.git`) or `gh auth login`.

**Never run `docker compose down -v`** unless you want to delete the compiled workspace volumes.
