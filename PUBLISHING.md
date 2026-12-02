# Publishing ORBIT to GitHub

The public repository is https://github.com/brandosabatini/orbit-dsl.

For a fresh clone, use `git pull` and push your branch normally. For this prepared project archive, run:

```bash
bash scripts/publish.sh
```

The script verifies the `origin` URL, fetches `origin/main`, and attempts a non-destructive merge before pushing. It never force-pushes. If Git reports a conflict, inspect `git status`, resolve each file deliberately, `git add` the resolved files, commit the merge, and rerun the script.

If Git identity is missing, configure it once:

```bash
git config --global user.name "Your GitHub name"
git config --global user.email "Your GitHub commit email"
```

For Devpost, use the text in `docs/DEVPOST-FIELDS.md` and `docs/DEVPOST.md`. Upload `assets/devpost-thumbnail.png` as the thumbnail and `assets/architecture.png` as a gallery image. Add a public video URL only after recording the working demo described in `docs/DEMO.md`.
