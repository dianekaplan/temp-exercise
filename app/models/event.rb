class Event < ApplicationRecord
  [ :performer, :content, :scheduled_at ].each do |attr|
    validates attr, presence: true
  end

  scope :future, -> { where('scheduled_at > ?', DateTime.current) }
  scope :past, -> { where('scheduled_at <= ?', DateTime.current) }
end
