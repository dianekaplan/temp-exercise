class RenameEventsWhenToScheduledAt < ActiveRecord::Migration[7.1]
  def change
    rename_column :events, :when, :scheduled_at
  end
end
