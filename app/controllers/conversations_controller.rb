class ConversationsController < ApplicationController
  before_action :require_login

  def index
    # Вибираємо всі конверсейшени, де поточний користувач — або sender, або receiver
    @conversations = Conversation.where("sender_id = ? OR receiver_id = ?", current_user.id, current_user.id)
  end

  def show
    @conversation = Conversation.find(params[:id])
    @messages = @conversation.messages.order(created_at: :asc)
    @user = other_participant(@conversation)
  end

  def create
    receiver = User.find(params[:receiver_id])
    sender = current_user

    @conversation = Conversation.between(sender.id, receiver.id)

    unless @conversation
      @conversation = Conversation.create(sender_id: sender.id, receiver_id: receiver.id)
    end

    redirect_to conversation_path(@conversation)
  end

  private

  def other_participant(conversation)
    [conversation.sender, conversation.receiver].find { |u| u != current_user }
  end
end
