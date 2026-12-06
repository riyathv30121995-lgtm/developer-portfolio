#!/usr/bin/env python3
"""Fetch public GitHub profile data via the REST API and save it as JSON."""

from datetime import datetime, timezone
import json
from pathlib import Path
import sys
import urllib.error
import urllib.request


def fetch_json(url: str) -> dict:
    """Send a GET request with a User-Agent header and return parsed JSON."""
    req = urllib.request.Request(
        url,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": "DeveloperPortfolio-Capstone/1.0",
        },
    )
    with urllib.request.urlopen(req, timeout=15) as response:
        return json.loads(response.read().decode("utf-8"))


def main() -> int:
    username = sys.argv[1] if len(sys.argv) > 1 else "octocat"
    profile_url = f"https://api.github.com/users/{username}"
    repos_url = f"https://api.github.com/users/{username}/repos?sort=updated&per_page=5"

    try:
        profile = fetch_json(profile_url)
        repos = fetch_json(repos_url)
    except urllib.error.HTTPError as exc:
        print(f"HTTP Error {exc.code}: {exc.reason} ({profile_url})", file=sys.stderr)
        return 1
    except urllib.error.URLError as exc:
        print(f"Network Error: {exc.reason}", file=sys.stderr)
        return 1

    payload = {
        "fetched_at_utc": datetime.now(timezone.utc).isoformat(),
        "endpoint": profile_url,
        "user": {
            "login": profile.get("login"),
            "name": profile.get("name"),
            "bio": profile.get("bio"),
            "public_repos": profile.get("public_repos"),
            "followers": profile.get("followers"),
            "following": profile.get("following"),
            "html_url": profile.get("html_url"),
        },
        "recent_repositories": [
            {
                "name": repo.get("name"),
                "language": repo.get("language"),
                "stargazers_count": repo.get("stargazers_count"),
                "html_url": repo.get("html_url"),
            }
            for repo in repos
        ],
    }

    output_path = Path(__file__).resolve().parent / "api_response.json"
    output_path.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")

    print(f"Fetched GitHub profile for '{payload['user']['login']}'")
    print(f"Public Repos: {payload['user']['public_repos']}")
    print(f"Saved JSON response to: {output_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
