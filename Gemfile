# frozen_string_literal: true

source "https://rubygems.org"
ruby "3.4.2"

git_source(:github) do |repo_name|
  repo_name = "#{repo_name}/#{repo_name}" unless repo_name.include?("/")
  "https://github.com/#{repo_name}.git"
end

gem "active_model_serializers"
gem "api-pagination"
gem "bcrypt", "~> 3.1.7"
gem "figaro"
gem "jwt"
gem "nio4r", ">= 2.7.3"
gem "nokogiri", ">= 1.16"
gem "pg", "~> 1.3", ">= 1.3.3"
gem "puma"
gem "rack-cors"
gem "rails", "~> 8.1.0"
gem "ransack"
gem "will_paginate"

group :development, :test do
  gem "byebug", platforms: %i[mri mingw x64_mingw]
  gem "pry-rails"
end

group :development do
  gem "listen"
  gem "rubocop", require: false
  gem "rubocop-rails", require: false
  gem "spring"
  gem "spring-watcher-listen"
end

gem "tzinfo-data", platforms: %i[mingw mswin x64_mingw jruby]
