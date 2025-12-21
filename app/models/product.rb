class Product < ApplicationRecord
    validates :product_id, presence: true, uniqueness: true
end
