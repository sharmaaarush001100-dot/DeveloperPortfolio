import json
import urllib.request

def fetch(url, filename):
    with urllib.request.urlopen(url) as response:
        data = json.load(response)
    with open(filename, "w") as f:
        json.dump(data, f, indent=2)
    print("Saved", filename)

fetch("https://api.github.com/users/sharmaaarush001100-dot", "github_profile.json")
fetch("https://jsonplaceholder.typicode.com/posts", "sample_posts.json")
