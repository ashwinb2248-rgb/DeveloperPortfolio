"""Fetch a GitHub profile from the public API and save it as JSON.
Author: Ashwin Baghel (2601010049)
Usage: python3 fetch_github.py
"""
import json
import urllib.request

USERNAME = "ashwinb2248-rgb"
URL = f"https://api.github.com/users/{USERNAME}"

req = urllib.request.Request(URL, headers={"User-Agent": "DeveloperPortfolio"})
with urllib.request.urlopen(req) as resp:
    data = json.load(resp)

with open("github_profile.json", "w") as f:
    json.dump(data, f, indent=2)

print("Saved github_profile.json")
for key in ("login", "name", "public_repos", "followers", "following"):
    print(f"{key}: {data.get(key)}")
