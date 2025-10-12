class ChatroomsController < ApplicationController
  before_action :require_login

  def index
    @users = User.where.not(id: current_user.id)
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
