class Event < ApplicationRecord
 [ :performer, :content, :scheduled_at ].each do |attr|
    validates attr, presence: true
  end
end
