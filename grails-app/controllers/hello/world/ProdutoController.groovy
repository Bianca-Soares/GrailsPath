package hello.world

class ProdutoController {

    ProdutoService produtoService  // Injeção automática
    
    def index() {
        def produtos = produtoService.listarProdutos()
        [produtos: produtos]
    }
    
    def criar() {
        // Exibe formulário
    }
    
    def salvar() {
        def resultado = produtoService.salvarProduto(params)
        if (resultado.sucesso) {
            flash.message = "Produto salvo com sucesso!"
            redirect(action: 'index')
        } else {
            flash.error = "Erro ao salvar produto"
            render(view: 'criar')
        }
    }
    
    def buscar() {
        def produtos = produtoService.buscarPorNome(params.q)
        render(view: 'index', model: [produtos: produtos])
    }
}