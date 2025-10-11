# app/models/profile.rb
class Profile < ApplicationRecord
  belongs_to :user

  validates :user_id, presence: true
end


