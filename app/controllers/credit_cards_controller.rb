class CreditCardsController < ApplicationController
#   before_action :authenticate_user!
  before_action :set_credit_card, only: [:edit, :update, :destroy]

  def new
    @credit_card = CreditCard.new
  end

  def create
    @credit_card = current_user.credit_cards.build(credit_card_params)

    if @credit_card.save
      redirect_to profile_path, notice: "Card added successfully!"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @credit_card.update(credit_card_params)
      redirect_to profile_path, notice: "Card updated successfully!"
    else
      render :edit
    end
  end

  def destroy
    @credit_card.destroy
    redirect_to profile_path, notice: "Card deleted successfully!"
  end

  private

  def set_credit_card
    @credit_card = current_user.credit_cards.find_by(id: params[:id])
    redirect_to profile_path, alert: "Card not found" if @credit_card.nil?
  end

  def credit_card_params
    params.require(:credit_card).permit(:card_number, :expiry_date, :cvv)
  end


end
