class RemoveProdutoFromVenda < ActiveRecord::Migration[8.1]
  def change
    remove_reference :vendas, :produto, null: false, foreign_key: true
  end
end
