class User < ApplicationRecord

  has_secure_password

  has_many :tweets, dependent: :destroy
  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  has_one_attached :avatar
  has_many :likes, dependent: :destroy
  has_many :tweets
  has_many :comments

  has_many :conversations, foreign_key: :sender_id

  has_many :sent_conversations, class_name: 'Conversation', foreign_key: :sender_id, dependent: :destroy
  has_many :received_conversations, class_name: 'Conversation', foreign_key: :receiver_id, dependent: :destroy

  has_many :messages, dependent: :destroy


  def all_conversations
    Conversation.where("sender_id = ? OR recipient_id = ?", id, id)
  end

  def feed
    following_ids = Follow.where(follower_id: self.id).pluck(:followed_id)
    Tweet.where(user_id: following_ids + [self.id]).order(created_at: :desc)
  end

  # користувачі, яких цей користувач підписує

  has_many :active_follows, class_name: "Follow", foreign_key: :follower_id
  has_many :following, through: :active_follows, source: :followed

  # користувачі, які підписані на цього користувача

  has_many :passive_follows, class_name: "Follow", foreign_key: :followed_id
  has_many :followers, through: :passive_follows, source: :follower

  def self.search_by_username(query)
    where("username ILIKE ?", "%#{query}%") #регістронезалежний пошук
  end

  def follow(other_user)
    active_follows.create(followed_id: other_user.id)
  end

  def unfollow(other_user)
    active_follows.find_by(followed_id: other_user.id)&.destroy
  end

  def following?(other_user)
    following.include?(other_user)
  end

    
end
