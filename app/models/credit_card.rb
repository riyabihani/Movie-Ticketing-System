class CreditCard < ApplicationRecord
  belongs_to :user
  has_many :tickets, dependent: :destroy

  validates :card_number, presence: true, length: { is: 16 }, uniqueness: true
  validates :expiry_date, presence: true, format: { with: /\A\d{2}\/\d{2}\z/, message: "must be in MM/YY format" }
  validates :cvv, presence: true, length: { is: 3 }
end
