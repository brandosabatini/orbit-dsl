# ORBIT usage guide

This document is the command reference for the current CLI. Confirm option names with `orbit --help` and each subcommand's `--help` before a live demo.

## Install

```bash
python -m venv .venv
source .venv/bin/activate
pip install -e .
```

## Inspect available commands

```bash
orbit --help
```

## Validate a program

```bash
orbit validate examples/cms_cluster.orbit
```

## Compile a program

```bash
orbit compile examples/cms_cluster.orbit --output build/cms
```

## Simulate a drill

```bash
orbit simulate examples/cms_cluster.orbit --drill prometheus_loss
```

## Tests

```bash
python -m pytest -q
```

If a command differs in the installed build, use `orbit <command> --help` and update this guide to match the actual CLI before recording the video. Do not present an unverified command as working.
