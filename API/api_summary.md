# API Summary

## 1. GitHub Users API
- **Request:** `curl -s https://api.github.com/users/ashwinb2248-rgb | jq .`
- **Saved to:** `github_profile.json`
- **Key fields:** `login`, `id`, `avatar_url`, `html_url`, `public_repos`, `followers`, `following`, `created_at`
- **Use:** Returns public profile data for a GitHub account as JSON.

## 2. JSONPlaceholder Posts API
- **Request:** `curl -s https://jsonplaceholder.typicode.com/posts | jq '.[0:5]'`
- **Saved to:** `sample_posts.json`
- **Key fields:** `userId`, `id`, `title`, `body`
- **Use:** A free fake REST API for practice. `jq '.[0:5]'` keeps only the first five posts.

## 3. Python script
`fetch_github.py` calls the GitHub Users API with `urllib` and saves the response to `github_profile.json`. Run it with `python3 fetch_github.py` from inside `API/`.

## Tools used
- **curl** sends the HTTP GET request from the terminal.
- **jq** formats and filters JSON (`jq .` pretty-prints, `jq '.[0:5]'` slices an array).

## What I learned
REST APIs return structured JSON over HTTP. Status codes, endpoints and fields matter, and `jq` makes the data readable.
