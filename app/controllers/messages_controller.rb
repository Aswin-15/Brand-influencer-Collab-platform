class MessagesController < ApplicationController
  before_action :require_login

  def create
    @chatroom = Chatroom.find(params[:chatroom_id])
    @message = @chatroom.messages.build(message_params)
    @message.user = current_user

    if @message.save
      redirect_to chatroom_path(@chatroom)
    else
      # 🔧 Fix: make sure @messages exists even if save fails
      @messages = @chatroom.messages.order(:created_at)
      render "chatrooms/show", status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:body)
  end
end
