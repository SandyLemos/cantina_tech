# 🌭 Cantina Tech 3.0 - IF Baiano

O **Cantina Tech 3.0** é uma aplicação web desenvolvida em **Ruby on Rails** para gerenciar as operações diárias de uma cantina escolar. O projeto evoluiu de uma versão em Ruby puro (2.0) para um sistema robusto (3.0) com persistência em banco de dados, autenticação de usuários e relatórios gerenciais dinâmicos.



## 🎯 Objetivo do Projeto
Facilitar o registro de vendas, controle de estoque (produtos) e gestão de clientes (alunos), oferecendo uma visão clara do faturamento e desempenho da cantina através de uma interface intuitiva e personalizada com as cores do IF Baiano.

---

## 🛠️ Habilidades Treinadas
Este projeto consolidou conhecimentos fundamentais em desenvolvimento Web Full Stack:

* **Arquitetura MVC:** Organização do código seguindo o padrão Model-View-Controller.
* **Rotas RESTful:** Implementação de rotas inteligentes e recursos aninhados.
* **Banco de Dados Relacional:** Uso de associações `has_many` e `belongs_to` entre Vendas, Produtos e Clientes.
* **Segurança e Autenticação:** Controle de acesso robusto utilizando a Gem **Devise**.
* **Helpers e Lógica de View:** Uso de `collection_select` para evitar entrada manual de IDs e filtros dinâmicos de saudação.
* **Business Intelligence (BI) Básico:** Desenvolvimento de lógica para cálculo de faturamento total e identificação de produtos mais vendidos.
* **Logs e Auditoria:** Monitoramento de atividades do sistema via logs do Rails.

---

## ⚙️ Ferramentas e Tecnologias
* **Linguagem:** Ruby 3.x
* **Framework:** Ruby on Rails 7.x
* **Banco de Dados:** SQLite 3
* **Autenticação:** Devise (Garantindo login e registro de usuários)
* **Frontend:** HTML5, CSS3 (Estilização inline e layouts dinâmicos com ERB)

---

## 📂 Estrutura de Navegação
O sistema foi desenhado para facilitar o fluxo de trabalho da cantina:

* **Início (Vendas):** Onde ocorre a operação principal de registro de pedidos.
* **Relatório Gerencial:** Acesso exclusivo a métricas de faturamento e desempenho.
* **Produtos e Clientes:** Módulos de cadastro e manutenção de estoque e usuários.

## 🚀 Como Rodar o Projeto

Siga os passos abaixo para configurar o ambiente e executar a aplicação:

### 1. Pré-requisitos
Certifique-se de ter instalado o **Ruby** e o **Rails** em sua máquina.

### 2. Instalação
Extraia os arquivos e acesse a pasta via terminal:

```bash
cd cantina_tech
```
Instale as dependências:
```bash
bundle install
```
### 3. Banco de Dados
Prepare o banco de dados e as tabelas:

```bash
rails db:create
rails db:migrate
```

### 4. Executando o Servidor
```bash
rails server
```

## 🌟 Créditos
Projeto desenvolvido como parte da avaliação de Ruby on Rails pela **Turma de Ruby - IF Baiano**, em parceria com o **CEPEDI** e **Bolsa Futuro Digital**. 💎

> **Status do Projeto:** 💎 Concluído (Etapa 2 - Transição para Rails)
