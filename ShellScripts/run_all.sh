#!/bin/bash
# Run this inside the repo on YOUR machine. It produces the real evidence files.
cd "$(dirname "$0")/.." || exit 1

echo "Saving Linux command output..."
{
  echo "### whoami"; whoami
  echo; echo "### pwd"; pwd
  echo; echo "### uname -a"; uname -a
  echo; echo "### ls -la"; ls -la
  echo; echo "### df -h"; df -h
  echo; echo "### date"; date
} > Linux/commands_output.txt

echo "Fetching API data..."
curl -s https://api.github.com/users/ashwinb2248-rgb | jq . > API/github_profile_curl.json
curl -s https://jsonplaceholder.typicode.com/posts | jq '.[0:5]' > API/sample_posts.json

echo "Running scripts..."
chmod +x ShellScripts/*.sh
(cd API && python3 fetch_github.py)
./ShellScripts/sysinfo.sh | tee Linux/sysinfo_output.txt
./ShellScripts/backup.sh

echo "Done. Now take screenshots, then git add / commit / push."
