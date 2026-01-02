const cds = require('@sap/cds')

module.exports = cds.service.impl(async function() {

    // --- 1. VALIDAÇÃO (Regra de Negócio) ---
    // Roda antes de criar um livro novo
    this.before('CREATE', 'Books', (req) => {
        const livro = req.data;

        if (livro.stock < 0) {
            req.error(400, 'Ei! O estoque não pode ser negativo.');
        }

        if (!livro.title) {
            req.error(400, 'O livro precisa ter um título!');
        }
    })


    // --- 2. AÇÃO (Botão Comprar) ---
    // Roda quando clica no botão "Comprar"
    this.on('submitOrder', 'Books', async (req) => {
        const { quantity } = req.data;
        
        // O ID vem na URL (ex: Books(1)/submitOrder), o CAP entrega em req.params
        // req.params pode vir como array ou objeto dependendo da versão, 
        // mas req.subject é o jeito mais seguro de pegar o alvo.
        
        // Atualiza o banco de dados
        const updateResult = await UPDATE(req.subject).with({
            stock: { '-=': quantity } // Subtrai a quantidade
        });

        // Valida se atualizou mesmo
        if (updateResult === 0) {
             return req.error(404, 'Erro: Livro não encontrado ou estoque insuficiente');
        }
        
        // Se deu certo, não precisa retornar nada específico, 
        // o CAP atualiza a tela automaticamente.
    })

})