class TicketsController < ApplicationController
  before_action :require_login
  before_action :set_show, only: [:new, :create]
  before_action :set_ticket, only: [:update]  # New before_action for update

  def index
    @tickets = Ticket.where(user_id: current_user.id) # Fetch only the logged-in user's tickets
  end
  
  def new
    @ticket = @show.tickets.build
    @ticket.build_credit_card(user: current_user)
  end

  def create
    quantity = params[:quantity].to_i
    credit_card = current_user.credit_cards.find(params[:credit_card_id])
    created_tickets = []
  
    ActiveRecord::Base.transaction do
      quantity.times do
        ticket = @show.tickets.build(ticket_params)
        ticket.user = current_user
        ticket.credit_card = credit_card  # Link the existing credit card directly
        created_tickets << ticket if ticket.save
      end
    end
  
    if created_tickets.size == quantity
      redirect_to tickets_path, notice: "#{quantity} ticket(s) booked successfully!"
    else
      flash.now[:alert] = "Booking failed. Please check your card details and available seats."
      render :new
    end
  rescue => e
    flash.now[:alert] = "An error occurred: #{e.message}"
    render :new
  end
  
  # Update action for status change
  def update
    if @ticket.update(ticket_params)
      redirect_to tickets_path, notice: 'Ticket status updated successfully.'
    else
      redirect_to tickets_path, alert: 'Failed to update ticket status.'
    end
  end

  private

  def set_show
    @show = Show.find(params[:show_id]) if params[:show_id].present?
  end

  # New method to set the ticket for update action
  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

  def ticket_params
    params.require(:ticket).permit(:status)
  end
end
