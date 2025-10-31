package hello.world

class HelloController {

    def index() { 
        render "Hello World!"
    }
    
    def saudar() {
        // Recebe parâmetro da URL: /hello/saudar?nome=João
        String nome = params.nome ?: "Visitante"
        render "Olá, ${nome}!"
    }
    
    def perfil() {
        // Passa dados para a view
        def usuario = [
            nome: "João Silva",
            idade: 30,
            cidade: "Porto Alegre"
        ]
        [usuario: usuario]  // Retorna Map para a view
    }
}