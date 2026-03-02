class Produto < ApplicationRecord
    has_many :item_pedidos 
    has_many :vendas, through: :item_pedidos
  end