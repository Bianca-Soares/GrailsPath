package hello.world

class Produto {
    
    String nome
    String descricao
    BigDecimal preco
    Integer estoque
    Date dateCreated  // Grails preenche automaticamente
    Date lastUpdated  // Grails atualiza automaticamente
    
    static constraints = {
        nome blank: false, maxSize: 100
        descricao nullable: true, maxSize: 500
        preco min: 0.0, scale: 2
        estoque min: 0
    }
    
    String toString() {
        nome
    }
}