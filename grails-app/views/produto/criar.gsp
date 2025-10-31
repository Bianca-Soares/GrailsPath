<!DOCTYPE html>
<html>
<head>
    <meta name="layout" content="main"/>
    <title>Novo Produto</title>
    <style>
        .form-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .fieldcontain {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
            text-align: left !important;
        }
        
        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        
        input:focus, textarea:focus {
            outline: none;
            border-color: #4CAF50;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.3);
        }

        .form-actions {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
        }

        .btn-salvar {
            background-color: #4CAF50;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            margin-top: 10px;
        }

        .btn-cancelar {
            background-color: #6a6464ff;
            color: white;
            padding: 12px 30px;
            border-radius: 4px;
            text-decoration: none;
            text-align: center;
            font-size: 16px;
            font-weight: bold;
            margin-top: 10px;
            display: inline-block;
        }

        .btn-salvar:hover {
            color: white;
            background-color: #78cb7cff;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }

        .btn-cancelar:hover {
            color: white;
            background-color: #624847ff;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h1>Cadastrar Produto</h1>
        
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
            
            <div class="form-actions">
                <g:link action="index" class="btn-cancelar">Cancelar</g:link>
                <g:submitButton name="salvar" value="Salvar Produto" class="btn-salvar"/>
            </div>
        </g:form>
    </div>
</body>
</html>