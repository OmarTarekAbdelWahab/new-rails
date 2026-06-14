class User < ApplicationRecord
  validates :name, :dob, :email, :phone_number, presence: true
  validates :email, uniqueness: true

  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  has_many :posts, foreign_key: "user_id", dependent: :destroy

  has_many :post_editors, dependent: :destroy
  has_many :edited_posts, through: :post_editors, source: :post
end
