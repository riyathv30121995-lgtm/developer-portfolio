# Q3 — CO3 | API Interaction & JSON Response

This directory demonstrates interacting with a public REST API using Python 3's standard library (`urllib.request` and `json`) and persisting structured JSON output.

## Files Included
- [`fetch_github_api.py`](./fetch_github_api.py) — Python script that queries the GitHub REST API (`/users/<username>` and `/users/<username>/repos`), extracts key profile and repository fields, and writes formatted JSON.
- [`api_response.json`](./api_response.json) — Real JSON response captured from the GitHub API.

## How to Run
Run with the default user (`octocat`) or pass your own GitHub username:

```bash
python3 API/fetch_github_api.py
# Or with your own GitHub username:
python3 API/fetch_github_api.py <your-github-username>
```

## API Details
- **Endpoint:** `https://api.github.com/users/{username}`
- **Method:** `GET`
- **Headers:** `Accept: application/vnd.github+json`, `User-Agent: DeveloperPortfolio-Capstone/1.0`
- **Output Format:** Pretty-printed JSON saved to `API/api_response.json`
