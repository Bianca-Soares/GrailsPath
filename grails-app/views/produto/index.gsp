<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Lista de Produtos</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #4CAF50;
            color: #4CAF50;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            margin-bottom: 20px;
        }
        .empty {
            text-align: center;
            padding: 40px;
            color: #999;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Lista de Produtos</h1>
        
        <g:link action="criar" class="btn">+ Novo Produto</g:link>
        
        <g:if test="${produtos}">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Descrição</th>
                        <th>Preço</th>
                        <th>Estoque</th>
                    </tr>
                </thead>
                <tbody>
                    <g:each in="${produtos}" var="produto">
                        <tr>
                            <td>${produto.id}</td>
                            <td>${produto.nome}</td>
                            <td>${produto.descricao ?: '-'}</td>
                            <td>R$ <g:formatNumber number="${produto.preco}" type="currency" currencyCode="BRL"/></td>
                            <td>${produto.estoque}</td>
                        </tr>
                    </g:each>
                </tbody>
            </table>
        </g:if>
        <g:else>
            <div class="empty">
                <p>Nenhum produto cadastrado.</p>
                <g:link action="criar" class="btn">Cadastrar primeiro produto</g:link>
            </div>
        </g:else>
    </div>
    
    <script>
        console.log('Total de produtos:', ${produtos?.size() ?: 0});
    </script>
</body>
</html>