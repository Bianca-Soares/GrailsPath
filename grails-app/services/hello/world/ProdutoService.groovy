package hello.world

import grails.transaction.Transactional

@Transactional
class ProdutoService {

    def listarProdutos() {
        return Produto.list(sort: 'nome')
    }
    
    def buscarPorNome(String nome) {
        return Produto.findAllByNomeIlike("%${nome}%")
    }
    
    def salvarProduto(Map params) {
        def produto = new Produto(params)
        if (produto.save(flush: true)) {
            return [sucesso: true, produto: produto]
        } else {
            return [sucesso: false, erros: produto.errors]
        }
    }
}