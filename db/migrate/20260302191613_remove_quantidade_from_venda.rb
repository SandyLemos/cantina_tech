class RemoveQuantidadeFromVenda < ActiveRecord::Migration[8.1]
  def change
    remove_column :vendas, :quantidade, :integer
  end
end
