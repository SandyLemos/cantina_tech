class CreateClientes < ActiveRecord::Migration[8.1]
  def change
    create_table :clientes do |t|
      t.string :nome
      t.string :tipo_cliente
      t.string :matricula

      t.timestamps
    end
  end
end
