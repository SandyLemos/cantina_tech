json.extract! venda, :id, :data_hora, :quantidade, :cliente_id, :produto_id, :funcionario_id, :created_at, :updated_at
json.url venda_url(venda, format: :json)
