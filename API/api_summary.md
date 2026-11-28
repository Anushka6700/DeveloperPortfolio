# API Integration Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP methods such as GET, POST, PUT and DELETE.

## 2. HTTP Status Codes

- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 3. Tools Used

- **curl:** Used to send HTTP requests and fetch data from APIs.
- **jq:** Used to read, filter and format JSON data.

## 4. GitHub API

The GitHub REST API was used to retrieve public profile information, including name, public repositories, followers and account creation date.

## 5. JSONPlaceholder API

The JSONPlaceholder API was used to retrieve sample post data in JSON format.

## 6. jq Filter

The following command extracts selected fields from the GitHub profile:

`jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json`
