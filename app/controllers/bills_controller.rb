class BillsController < ApplicationController
  def new
    @denominations = [500, 50, 20, 10, 5, 2, 1]
    @products = Product.all
  end

  def create
    @customer_email = params[:customer_email]
    
    # FIX: Convert params to a hash before calling sum
    customer_cash_params = params[:customer_denoms].to_unsafe_h
    @paid_amount = customer_cash_params.sum { |denom, count| denom.to_i * count.to_i }
    
    @items_details = []
    total_without_tax = 0
    total_tax = 0

    if params[:items].present?
      params[:items].each do |item_data|
        product = Product.find_by(product_id: item_data[:product_id])
        qty = item_data[:quantity].to_i

        if product && qty > 0
          line_price = product.price_per_unit * qty
          line_tax = line_price * (product.tax_percentage / 100.0)
          
          @items_details << {
            id: product.product_id,
            unit_price: product.price_per_unit,
            qty: qty,
            purchase_price: line_price,
            tax_percentage: product.tax_percentage,
            tax_payable: line_tax,
            total: line_price + line_tax
          }
          
          total_without_tax += line_price
          total_tax += line_tax
        end
      end
    end

    @total_without_tax = total_without_tax
    @total_tax_payable = total_tax
    @net_price = total_without_tax + total_tax
    @rounded_net_price = @net_price.floor
    @balance_due = @paid_amount - @rounded_net_price

    # Shopkeeper's return denominations
    @balance_denominations = calculate_denominations(@balance_due)
    
    render :show 
  end

  private

  def calculate_denominations(amount)
    available = [500, 50, 20, 10, 5, 2, 1]
    result = {}
    remaining = amount.to_i
    available.each do |bill|
      count = remaining / bill
      if count > 0
        result[bill] = count
        remaining %= bill
      end
    end
    result
  end
end