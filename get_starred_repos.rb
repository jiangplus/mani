#!/usr/bin/env ruby
# frozen_string_literal: true

require 'octokit'
require 'toml-rb'
require 'dotenv'
require 'date'

# Load environment variables from .env file
Dotenv.load

# Get GitHub token from environment variable
github_token = ENV['GITHUB_TOKEN']

unless github_token
  puts "Error: GITHUB_TOKEN environment variable is not set."
  puts "Please create a .env file with GITHUB_TOKEN=your_token_here"
  exit 1
end

# Initialize Octokit client
client = Octokit::Client.new(access_token: github_token)
client.auto_paginate = true
client.per_page = 100

puts "Fetching your starred repositories..."

begin
  # Get all starred repositories
  starred_repos = client.starred

  puts "Found #{starred_repos.count} starred repositories"

  # Transform repositories to TOML-friendly format
  repos_data = starred_repos.map do |repo|
    {
      'id' => repo.id,
      'name' => repo.name,
      'full_name' => repo.full_name,
      'description' => repo.description || '',
      'url' => repo.html_url,
      'api_url' => repo.url,
      'clone_url' => repo.clone_url,
      'ssh_url' => repo.ssh_url,
      'language' => repo.language || '',
      'stars' => repo.stargazers_count,
      'forks' => repo.forks_count,
      'watchers' => repo.watchers_count,
      'open_issues' => repo.open_issues_count,
      'is_fork' => repo.fork,
      'is_archived' => repo.archived,
      'is_private' => repo.private,
      'created_at' => repo.created_at.iso8601,
      'updated_at' => repo.updated_at.iso8601,
      'pushed_at' => repo.pushed_at ? repo.pushed_at.iso8601 : '',
      'default_branch' => repo.default_branch || '',
      'topics' => repo.topics || []
    }
  end

  # Create TOML structure
  toml_content = {
    'metadata' => {
      'generated_at' => DateTime.now.iso8601,
      'total_repositories' => repos_data.count,
      'github_username' => client.user.login,
      'github_user_id' => client.user.id,
    },
    'repositories' => repos_data
  }

  # Convert to TOML and save to file
  toml_string = TomlRB.dump(toml_content)

  output_file = 'starred_repos.toml'
  File.write(output_file, toml_string)

  puts "Successfully saved #{repos_data.count} repositories to #{output_file}"

rescue Octokit::Unauthorized => e
  puts "Error: Invalid or expired GitHub token. Please check your GITHUB_TOKEN."
  puts e.message
  exit 1
rescue Octokit::Error => e
  puts "Error fetching repositories: #{e.message}"
  exit 1
rescue StandardError => e
  puts "Unexpected error: #{e.message}"
  puts e.backtrace
  exit 1
end
