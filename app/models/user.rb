class User < ApplicationRecord
  has_secure_password

  has_many :credit_cards, dependent: :destroy
  has_many :tickets, dependent: :destroy
  
  validates :name, presence: true
  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { minimum: 6 }, allow_blank: true, on: :update
  validates :phone_number, presence: true, length: { minimum: 10, maximum: 15 },  on: :update, allow_blank: true
  validates :address, presence: true, allow_blank: true
end
