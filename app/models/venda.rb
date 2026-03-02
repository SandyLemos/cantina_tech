class Venda < ApplicationRecord
  belongs_to :cliente
  belongs_to :funcionario
  has_many :item_pedidos, dependent: :destroy
  has_many :produtos, through: :item_pedidos


  accepts_nested_attributes_for :item_pedidos, allow_destroy: true, reject_if: :all_blank
end
