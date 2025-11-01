# GitHub Starred Repositories Exporter

A Ruby script that fetches all your starred GitHub repositories and saves them to a TOML file.

## Prerequisites

- Ruby (2.7 or higher)
- Bundler gem installed: `gem install bundler`
- A GitHub Personal Access Token with the `public_repo` scope (or `repo` scope for private repos)

## Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Create a `.env` file with your GitHub token:
   ```bash
   cp .env.example .env
   ```

   Then edit `.env` and add your GitHub Personal Access Token:
   ```
   GITHUB_TOKEN=your_github_personal_access_token_here
   ```

## How to Get a GitHub Personal Access Token

1. Go to GitHub Settings > Developer settings > Personal access tokens > Tokens (classic)
2. Click "Generate new token (classic)"
3. Give it a descriptive name (e.g., "Starred Repos Exporter")
4. Select the `public_repo` scope (or `repo` if you want private repos too)
5. Click "Generate token"
6. Copy the token and add it to your `.env` file

## Usage

Run the script:
```bash
ruby get_starred_repos.rb
```

Or make it executable and run directly:
```bash
chmod +x get_starred_repos.rb
./get_starred_repos.rb
```

The script will create a `starred_repos.toml` file containing all your starred repositories with their details.

## Output Format

The TOML file contains:
- Metadata (generation time, total count, username)
- Repository details (name, description, URLs, stats, dates, topics, etc.)

## Dependencies

- [octokit](https://github.com/octokit/octokit.rb) - GitHub API client
- [toml-rb](https://github.com/emancu/toml-rb) - TOML parser/generator
- [dotenv](https://github.com/bkeepers/dotenv) - Load environment variables from .env file
