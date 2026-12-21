# Lab: Docker basics

A hands-on lab of the [MLOps MENA Academy](https://academy.mlopsmena.com). You write a `Dockerfile`, push it, and GitHub Actions grades it for free. The academy then shows your result on the lab page.

## How to do it

1. Click **Use this template → Create a new repository**. Keep the name `lab-docker-basics` and make the repository **public** (the academy reads the public result, nothing else).
2. Open your new repository in a **Codespace** (Code → Codespaces → Create), or clone it.
3. Edit `Dockerfile` until it does what the tasks below ask. `app.py` is the small program to containerise: do not change it.
4. Test it yourself: `docker build -t lab . && docker run --rm lab`
5. Commit and push. The **Autograding** workflow runs. Green means every check passed.
6. Back on the academy lab page, type your GitHub username and press **Check my result**.

## The tasks

1. `Dockerfile` builds without errors.
2. The image is based on a slim Python image (`python:3.x-slim`).
3. The container runs as a **non-root** user.
4. `docker run` prints `Hello from MLOps MENA Academy` (the output of `app.py`).
5. The image has a `HEALTHCHECK`.

## Notes

- The grading workflow lives in this template repository (`.github/workflows/grade.yml`) and your repository only calls it, so there is nothing to configure.
- Your result is a practice tick: it proves you did the lab, it does not give points or a certificate.
