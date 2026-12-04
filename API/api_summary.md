## What is a REST API?
A REST API is a web interface that uses standard HTTP requests to exchange structured data (usually JSON) between a client and a server over the network. Stateless requests allow clients to read or modify resources cleanly through predictable endpoints.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and the server returned the requested data (such as fetching GitHub profile or sample posts).
- **404 (Not Found):** The requested resource or endpoint URL does not exist on the server.

## How `jq` Was Used
- `{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}` creates a new JSON object containing only those four fields from the GitHub profile response (`.name`, `.public_repos`, `.followers`, and `.created_at` extract the respective keys).
- `length` counts and prints the total number of items in the JSON array returned by the posts endpoint.
