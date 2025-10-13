class Message < ApplicationRecord
  belongs_to :chatroom, touch: true
  belongs_to :user
  
  # after_create_commit -> { broadcast_append_to chatroom }

  validates :body, presence: true
end
