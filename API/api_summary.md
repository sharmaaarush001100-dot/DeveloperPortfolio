# API Summary

## What is a REST API?

A REST API is a way for one program to ask another program for data over the internet, using normal web requests. The server sends the data back, usually as JSON, and the client can then use that data in its own program.

## HTTP Status Codes

- 200 OK: the request worked and the server sent back the data asked for.
- 404 Not Found: the server could not find the resource at that address, for example a post or user that does not exist.

## GitHub Profile - jq Extraction

Command used:

```
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

What each part does:

- `cat API/github_profile.json` - reads the saved GitHub profile JSON file
- `jq` - a command line tool for reading and filtering JSON
- `.name` - picks out the name field
- `.public_repos` - picks out the number of public repos, renamed to repos
- `.followers` - picks out the number of followers
- `.created_at` - picks out the date the account was created, renamed to joined

Output:

```json
{
  "name": "Aarush Sharma",
  "repos": 1,
  "followers": 0,
  "joined": "2026-11-26T03:36:03Z"
}
```

Note: the name field is "Aarush Sharma" in the live API response. The account was created on 26 Nov 2026 and has 1 public repo (cse103-lab-LAB3) and 0 followers at the time of this check.

## Sample Posts

The posts file (API/sample_posts.json) was fetched from https://jsonplaceholder.typicode.com/posts. `jq length API/sample_posts.json` gives 100, so there are 100 sample posts in the file.
