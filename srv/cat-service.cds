using sap.capire.bookshop from '../db/schema'; // Importando a tabela

service CatalogService {
    entity Books as projection on bookshop.Books actions {
        // Criando a ação "submitOrder" que pertence a este livro
        action submitOrder(quantity: Integer); 
    }
}

// 1. Adicionando títulos bonitos às colunas
annotate CatalogService.Books with {
    ID     @title: 'Código Interno' @UI.Hidden; // Esconde o ID da tela
    title  @title: 'Título da Obra';
    author @title: 'Nome do Autor';
    stock  @title: 'Saldo em Estoque';
}

// 2. Definindo a ordem das colunas na tabela e o Botão
annotate CatalogService.Books with @(
    UI: {
        LineItem: [
            // Botão de Ação (Vem primeiro para ficar no topo da tabela)
            { $Type: 'UI.DataFieldForAction', Label: 'Comprar', Action: 'submitOrder' },
            
            // Colunas normais
            { Value: title, Label: 'Obra' },
            { Value: author, Label: 'Escritor' },
            { Value: stock,  Label: 'Quantidade' }
        ],
        
        HeaderInfo: {
            TypeName: 'Livro',
            TypeNamePlural: 'Livros',
            Title: { Value: title },
            Description: { Value: author }
        }
    }
);


// 3. Side Effects: Atualizar a tela automaticamente após a ação
annotate CatalogService.Books actions {
    submitOrder @(
        Common.SideEffects : {
            TargetProperties : ['in/stock']
        }
    );
}