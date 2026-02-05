module Admin
  module Dashboard
    class TicketsController < ApplicationController
      before_action :require_admin
      before_action :set_ticket, only: [:update, :destroy]

      def index
        if params[:query].present?
          @tickets = Ticket.joins(show: :movie)
                           .where("LOWER(movies.title) LIKE ?", "%#{params[:query].downcase}%")
                           .includes(:user, show: :movie)
        else
          @tickets = Ticket.includes(:user, show: :movie).all
        end
      end

      def new
        @ticket = Ticket.new
      end
    
      def create
        admin_credit_card = CreditCard.find_by(card_number: "4111111111111111") # Admin's Credit Card
      
        @ticket = Ticket.new(ticket_params)
        @ticket.credit_card = admin_credit_card # Assign the hardcoded credit card
      
        if @ticket.save
          redirect_to admin_dashboard_tickets_path, notice: "Ticket successfully created!"
        else
          flash.now[:alert] = "Failed to create ticket. Please check the details."
          render :new
        end
      end      

      def update
        if @ticket.update(ticket_params)
          redirect_to admin_dashboard_tickets_path, notice: "Ticket status updated successfully."
        else
          redirect_to admin_dashboard_tickets_path, alert: "Failed to update ticket."
        end
      end

      def destroy
        @ticket.destroy
        redirect_to admin_dashboard_tickets_path, notice: "Ticket deleted successfully."
      end

      private

      def set_ticket
        @ticket = Ticket.find(params[:id])
      end

      def ticket_params
        params.require(:ticket).permit(:status,:user_id, :show_id)
      end
    end
  end
end
