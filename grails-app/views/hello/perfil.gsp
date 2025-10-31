<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Perfil do Usuário</title>
    <style>
        .card {
            max-width: 400px;
            margin: 50px auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .info { margin: 10px 0; }
        .label { font-weight: bold; color: #555; }
    </style>
</head>
<body>
    <div class="card">
        <h2>Perfil do Usuário</h2>
        
        <div class="info">
            <span class="label">Nome:</span> 
            <g:if test="${usuario.nome}">
                ${usuario.nome}
            </g:if>
            <g:else>
                Não informado
            </g:else>
        </div>
        
        <div class="info">
            <span class="label">Idade:</span> ${usuario.idade} anos
        </div>
        
        <div class="info">
            <span class="label">Cidade:</span> ${usuario.cidade}
        </div>
        
        <!-- Loop com g:each -->
        <h3>Linguagens</h3>
        <ul>
            <g:each in="${['Groovy', 'Java', 'JavaScript']}" var="lang">
                <li>${lang}</li>
            </g:each>
        </ul>
    </div>
    
    <script>
        console.log('Usuário:', '${usuario.nome}');
    </script>
</body>
</html>