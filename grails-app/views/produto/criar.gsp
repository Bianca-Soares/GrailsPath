<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Novo Produto</title>
</head>
<body>
    <h1>Cadastrar Produto</h1>
    
    <g:if test="${flash.message}">
        <div class="message">${flash.message}</div>
    </g:if>
    
    <g:form action="salvar">
        <div class="fieldcontain">
            <label for="nome">Nome:</label>
            <g:textField name="nome" required="true"/>
        </div>
        
        <div class="fieldcontain">
            <label for="descricao">Descrição:</label>
            <g:textArea name="descricao" rows="3"/>
        </div>
        
        <div class="fieldcontain">
            <label for="preco">Preço:</label>
            <g:field type="number" name="preco" step="0.01" required="true"/>
        </div>
        
        <div class="fieldcontain">
            <label for="estoque">Estoque:</label>
            <g:field type="number" name="estoque" required="true"/>
        </div>
        
        <g:submitButton name="salvar" value="Salvar"/>
    </g:form>
</body>
</html>