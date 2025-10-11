class User < ApplicationRecord
  
  has_secure_password
  
  has_one :profile, dependent: :destroy
  has_many :reviews, dependent: :destroy
  accepts_nested_attributes_for :profile
  after_create :create_profile_record

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, inclusion: { in: ["brand", "influencer"] }

  private

  def create_profile_record
    Profile.create(user: self)
  end

end
