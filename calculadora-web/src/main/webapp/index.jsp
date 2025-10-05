<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Calculadora EJB</title>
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

        h2 { margin-bottom: 20px; }

        form {
            background: rgba(255, 255, 255, 0.1);
            padding: 25px 35px;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }

        input, select, button {
            margin: 10px;
            padding: 10px;
            border-radius: 8px;
            border: none;
            font-size: 16px;
        }

        input, select { width: 120px; }

        button {
            background: #00c6ff;
            color: white;
            cursor: pointer;
            transition: background 0.3s;
        }

        button:hover { background: #0072ff; }

        .note {
            font-size: 14px;
            margin-top: 15px;
            color: #ccc;
        }
    </style>
</head>
<body>
    <h2>Calculadora con EJB</h2>

    <form action="calcular" method="post">
        <input type="number" name="num1" step="any" placeholder="Número 1" required>

        <select name="operacion" id="operacion" onchange="toggleNum2()">
            <option value="suma">➕ Suma</option>
            <option value="resta">➖ Resta</option>
            <option value="multiplicacion">✖ Multiplicación</option>
            <option value="division">➗ División</option>
            <option value="modulo">% Módulo</option>
            <option value="cuadrado">⬛ Cuadrado</option>
        </select>

        <input type="number" name="num2" id="num2" step="any" placeholder="Número 2" required>

        <br>
        <button type="submit">Calcular</button>
    </form>

    <p class="note">Desarrollado con EJB + Servlet en GlassFish 💻</p>

    <script>
        function toggleNum2() {
            const operacion = document.getElementById("operacion").value;
            const num2 = document.getElementById("num2");
            if (operacion === "cuadrado") {
                num2.style.display = "none";
                num2.removeAttribute("required");
            } else {
                num2.style.display = "inline-block";
                num2.setAttribute("required", "true");
            }
        }
    </script>
</body>
</html>
