Sidekiq.configure_server do |config|
  config.redis = { url: ENV['REDIS_URL'] || 'redis://localhost:6379/0' }
end

Sidekiq.configure_client do |config|
  config.redis = { url: ENV['REDIS_URL'] || 'redis://localhost:6379/0' }
end

#redis- a remote dictionary center, kind of like a database but more for "cache-ing", it stores memory, reads and writes really fast, it's really reliable

#sidekiq- Sidekiq uses Redis to store job details, retry counts, schedules, and more.

#This allows your Rails app to offload tasks effectively, without blocking the main web server.

