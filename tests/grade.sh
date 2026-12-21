#!/usr/bin/env bash
# Grades Dockerfile in the current directory. Exit 0 only if every check passes.
set -u
fail=0
summary="${GITHUB_STEP_SUMMARY:-/dev/null}"
{ echo "| Check | Result |"; echo "|---|---|"; } >> "$summary"

pass() { echo "PASS  $1"; echo "| $1 | ✅ |" >> "$summary"; }
miss() { echo "FAIL  $1: $2"; echo "| $1 | ❌ $2 |" >> "$summary"; fail=1; }

if [ ! -f Dockerfile ]; then miss "1 builds" "no Dockerfile"; exit 1; fi

if docker build -t lab:test . >/tmp/build.log 2>&1; then
  pass "1 builds"
else
  tail -n 20 /tmp/build.log; miss "1 builds" "docker build failed"; exit 1
fi

if grep -Eiq '^FROM[[:space:]]+(--platform=[^ ]+[[:space:]]+)?python:3[^ ]*-slim' Dockerfile; then
  pass "2 slim python base"
else miss "2 slim python base" "use FROM python:3.x-slim"; fi

user="$(docker inspect -f '{{.Config.User}}' lab:test)"
if [ -n "$user" ] && [ "$user" != "root" ] && [ "$user" != "0" ]; then
  pass "3 non-root user"
else miss "3 non-root user" "add a USER that is not root"; fi

out="$(timeout 60 docker run --rm lab:test 2>&1 || true)"
if [ "$out" = "Hello from MLOps MENA Academy" ]; then
  pass "4 prints the greeting"
else miss "4 prints the greeting" "got: $(echo "$out" | head -c 120)"; fi

hc="$(docker inspect -f '{{if .Config.Healthcheck}}yes{{end}}' lab:test)"
if [ "$hc" = "yes" ]; then
  pass "5 healthcheck"
else miss "5 healthcheck" "add a HEALTHCHECK"; fi

exit "$fail"
