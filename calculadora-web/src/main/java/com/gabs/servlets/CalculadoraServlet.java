package com.gabs.servlets;

import com.gabs.CalculadoraBean;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/calcular")
public class CalculadoraServlet extends HttpServlet {

    @EJB
    private CalculadoraBean calculadora;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        double a = 0;
        double b = 0;
        double resultado = 0;
        String operacion = request.getParameter("operacion");

        try {
            a = Double.parseDouble(request.getParameter("num1"));
            if (!"cuadrado".equals(operacion)) {
                b = Double.parseDouble(request.getParameter("num2"));
            }

            switch (operacion) {
                case "suma" -> resultado = calculadora.sumar(a, b);
                case "resta" -> resultado = calculadora.restar(a, b);
                case "multiplicacion" -> resultado = calculadora.multiplicar(a, b);
                case "division" -> resultado = calculadora.dividir(a, b);
                case "modulo" -> resultado = calculadora.modulo(a, b);
                case "cuadrado" -> resultado = calculadora.cuadrado(a);
                default -> throw new IllegalArgumentException("Operación no válida");
            }

            request.setAttribute("resultado", resultado);
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
        }

        request.getRequestDispatcher("resultado.jsp").forward(request, response);
    }
}
