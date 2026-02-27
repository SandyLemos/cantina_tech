Rails.application.routes.draw do
devise_for :users

  root "vendas#index"

  get 'relatorios', to: 'vendas#relatorios', as: :relatorios_vendas

  resources :vendas
  resources :produtos
  resources :clientes
  resources :funcionarios
end