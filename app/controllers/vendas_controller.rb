class VendasController < ApplicationController
  before_action :set_venda, only: %i[ show edit update destroy ]

  # GET /vendas
  def index
    # Usamos .includes para carregar os dados de uma vez e evitar lentidão
    @vendas = Venda.includes(item_pedidos: :produto).all
    @produtos = Produto.all
  end

  def show
  end

  # GET /vendas/new
  def new
    @venda = Venda.new
    @venda.item_pedidos.build # Começa com pelo menos uma linha de produto
  end

  def edit
  end

  # POST /vendas
  def create
    @venda = Venda.new(venda_params)

    # LÓGICA SEM JAVASCRIPT: Se clicou em "Adicionar Linha", não salva, apenas aumenta o form
    if params[:add_item]
      @venda.item_pedidos.build
      render :new, status: :unprocessable_entity
    else
      respond_to do |format|
        if @venda.save
          Rails.logger.info "REGISTRO DE ATIVIDADE: Venda ID ##{@venda.id} realizada com sucesso em #{Time.now}"
          format.html { redirect_to @venda, notice: "Venda criada com sucesso." }
          format.json { render :show, status: :created, location: @venda }
        else
          format.html { render :new, status: :unprocessable_entity }
          format.json { render json: @venda.errors, status: :unprocessable_entity }
        end
      end
    end
  end

  # PATCH/PUT /vendas/1
  def update
    @venda.assign_attributes(venda_params)

    # LÓGICA SEM JAVASCRIPT: Se clicou em "Adicionar Linha" na edição
    if params[:add_item]
      @venda.item_pedidos.build
      render :edit, status: :unprocessable_entity
    else
      respond_to do |format|
        if @venda.save
          format.html { redirect_to @venda, notice: "Venda atualizada com sucesso.", status: :see_other }
          format.json { render :show, status: :ok, location: @venda }
        else
          format.html { render :edit, status: :unprocessable_entity }
          format.json { render json: @venda.errors, status: :unprocessable_entity }
        end
      end
    end
  end

  def destroy
    @venda.destroy!
    respond_to do |format|
      format.html { redirect_to vendas_path, notice: "Venda excluída.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def relatorios
    @vendas = Venda.all
    @total_geral = ItemPedido.sum("quantidade * preco_unitario")
    

    @atendimentos_por_funcionario = Venda.joins(:funcionario).group("funcionarios.nome").count
    
    resultado = ItemPedido.group(:produto_id).sum(:quantidade).max_by { |_, qtd| qtd }
  
    if resultado
      @produto_mais_vendido = [Produto.find(resultado[0]), resultado[1]]
    end
    
    Rails.logger.info "LOG_CANTINA: Relatórios gerados em #{Time.now}"
  end

  private

  def set_venda
    @venda = Venda.find(params[:id])
  end

  def venda_params
    params.require(:venda).permit(:data_hora, :cliente_id, :funcionario_id, 
      item_pedidos_attributes: [:id, :produto_id, :quantidade, :preco_unitario, :_destroy])
  end
end