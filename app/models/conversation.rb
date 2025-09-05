class Conversation < ApplicationRecord
  belongs_to :sender, class_name: 'User'
  belongs_to :receiver, class_name: 'User'

  has_many :messages, dependent: :destroy

  validates :sender_id, uniqueness: { scope: :receiver_id }

  def self.between(user1_id, user2_id)
    where(sender_id: user1_id, receiver_id: user2_id).or(
      where(sender_id: user2_id, receiver_id: user1_id)
    )
  end
end
