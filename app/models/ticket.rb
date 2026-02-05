class Ticket < ApplicationRecord
  belongs_to :user
  belongs_to :show
  belongs_to :credit_card, optional: true


  accepts_nested_attributes_for :credit_card

  before_create :generate_confirmation_number

  validates :status, inclusion: { in: ["Booked", "Cancelled"] }, presence:true

  private

  def generate_confirmation_number
    self.confirmation_number = SecureRandom.hex(6).upcase
  end
end
