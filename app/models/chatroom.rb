class Chatroom < ApplicationRecord
  has_many :messages, dependent: :destroy

  belongs_to :sender, class_name: "User"
  belongs_to :receiver, class_name: "User"

  scope :between, -> (sender_id, receiver_id) do
    where(
      "(chatrooms.sender_id = :sender_id AND chatrooms.receiver_id = :receiver_id) OR
       (chatrooms.sender_id = :receiver_id AND chatrooms.receiver_id = :sender_id)",
      sender_id: sender_id, receiver_id: receiver_id
    )
  end




    def other_user(current_user)
      current_user.id == sender_id ? receiver : sender
    end

end
