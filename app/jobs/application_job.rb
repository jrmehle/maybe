class ApplicationJob < ActiveJob::Base
  retry_on ActiveRecord::Deadlocked
  discard_on ActiveJob::DeserializationError
  queue_as :low_priority # default queue

  # Rails 8.1 removed the :default mode for this setting (and the adapter's say in it),
  # so jobs are now enqueued immediately unless a job class opts in. Without it, a job
  # enqueued inside a transaction (e.g. Syncable#sync_later) can run before the row it
  # references is committed, fail to deserialize, and be discarded below, leaving the
  # Sync stuck in "pending" and blocking every later sync. This restores the Rails 7.2
  # behavior for Sidekiq: wait until all open transactions have committed.
  self.enqueue_after_transaction_commit = true
end
