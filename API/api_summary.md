# REST API Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a web architecture style that allows applications to communicate over HTTP using standard methods such as GET, POST, PUT, and DELETE. It exposes resources through structured URLs (endpoints) and typically exchanges data in lightweight JSON format.

## HTTP Status Codes Observed
- **200 OK:** The request succeeded and the server returned the requested JSON resource.
- **404 Not Found:** The requested endpoint or resource does not exist on the server.

## jq Filter Explanation
Command used:

    cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- `cat API/github_profile.json |` passes the saved JSON file into `jq`.
- `{ ... }` constructs a new JSON object containing only the selected keys.
- `.name`, `.public_repos`, `.followers`, `.created_at` extract those specific fields from the root GitHub user object and map them to `name`, `repos`, `followers`, and `joined`.
