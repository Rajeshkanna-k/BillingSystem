class PurchasesController < ApplicationController
  def history
    # List all purchases for a customer email
    @email = params[:email]
    @purchases = Purchase.where(customer_email: @email).order(created_at: :desc) if @email.present?
  end

  def show
    # Show items for one specific purchase
    @purchase = Purchase.find(params[:id])
  end
end