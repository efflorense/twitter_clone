class MessagesController < ApplicationController
  before_action :require_login

  def create
  @conversation = Conversation.find(params[:conversation_id])
  @message = @conversation.messages.build(message_params)
  @message.sender = current_user
  @message.recipient = @conversation.sender == current_user ? @conversation.receiver : @conversation.sender

  if @message.save
    redirect_to conversation_path(@conversation)
  else
    @messages = @conversation.messages.order(created_at: :asc)
    @user = @conversation.sender == current_user ? @conversation.receiver : @conversation.sender
    flash.now[:alert] = "Повідомлення не надіслано"
    render 'conversations/show'
  end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end

  def other_participant(conversation)
    [conversation.sender, conversation.receiver].find { |u| u != current_user }
  end
end
