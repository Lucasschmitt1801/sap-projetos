# SAP BTP Bookshop - CAP & Fiori Elements

Este projeto é uma aplicação Full Stack desenvolvida utilizando o **SAP Cloud Application Programming Model (CAP)** com **Node.js**.

O objetivo foi explorar as capacidades do framework para criação de serviços OData V4 e interfaces Fiori Elements via anotações (Metadata Driven UI).

## 🚀 Tecnologias e Conceitos Aplicados

* **Backend:** Node.js & SAP CAP
* **Database:** SQLite (Persistência local)
* **Frontend:** SAP Fiori Elements (List Report & Object Page)
* **UI/UX:**
    * Anotações CDS para definição de layout (LineItem, HeaderInfo).
    * **Side Effects** para atualização automática de interface.
* **Lógica de Negócio:**
    * Custom Actions (Botão "Comprar").
    * Interceptadores de Serviço (Handlers `before` e `on`) para validação de estoque.

## 🛠 Como rodar localmente

1.  Clone o repositório.
2.  Instale as dependências: `npm install`.
3.  Inicie o servidor: `cds watch`.
4.  Acesse `http://localhost:4004`.
