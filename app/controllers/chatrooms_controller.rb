class ChatroomsController < ApplicationController
  before_action :require_login

  def index
  chat_user_ids = Chatroom.where("sender_id = :id OR receiver_id = :id", id: current_user.id)
                          .pluck(:sender_id, :receiver_id)
                          .flatten
                          .uniq
                          .reject { |id| id == current_user.id }

  @users = User.where(id: chat_user_ids).includes(:profile)
  @last_messages = {}

  @users.each do |user|
    last_chatroom = Chatroom.find_by(
      "(sender_id = :u1 AND receiver_id = :u2) OR (sender_id = :u2 AND receiver_id = :u1)",
      u1: current_user.id, u2: user.id
    )
    last_msg = last_chatroom&.messages&.order(created_at: :desc)&.first
    @last_messages[user.id] = last_msg
  end

  @users = @users.sort_by { |u| @last_messages[u.id]&.created_at || Time.zone.now }.reverse
end


  def show
    @chatroom = Chatroom.find(params[:id])
    @messages = @chatroom.messages.order(created_at: :asc)
    @message = Message.new
  end

  def create
    sender_id = current_user.id
    receiver_id = params[:receiver_id]

    chatroom = Chatroom.between(sender_id, receiver_id).first_or_create!(
      sender_id: sender_id, receiver_id: receiver_id
    )

    redirect_to chatroom_path(chatroom)
  end
end
