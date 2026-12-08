require "test_helper"

class ApplicationJobTest < ActiveSupport::TestCase
  # Guards against Rails upgrades changing the default again. See the comment in ApplicationJob.
  test "jobs are enqueued after the surrounding transaction commits" do
    assert_equal true, ApplicationJob.enqueue_after_transaction_commit
    assert_equal true, SyncJob.enqueue_after_transaction_commit
  end
end
