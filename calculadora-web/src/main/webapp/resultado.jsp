<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #2b5876, #4e4376);
            color: white;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        .box {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }

        h2 { margin-bottom: 10px; }

        .error { color: #ff6b6b; }

        a {
            color: #00c6ff;
            text-decoration: none;
            font-weight: bold;
            display: inline-block;
            margin-top: 15px;
        }

        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="box">
        <%
            String error = (String) request.getAttribute("error");
            Object resultado = request.getAttribute("resultado");

            if (error != null) {
        %>
            <h2 class="error">⚠ Error: <%= error %></h2>
        <%
            } else if (resultado != null) {
        %>
            <h2>Resultado: <%= resultado %></h2>
        <%
            } else {
        %>
            <h2 class="error">No se recibió ningún resultado.</h2>
        <%
            }
        %>

        <a href="index.jsp">⬅ Volver</a>
    </div>
</body>
</html>
