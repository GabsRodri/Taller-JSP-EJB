package com.gabs;

import jakarta.ejb.Stateless;

@Stateless
public class CalculadoraBean {

    public double sumar(double a, double b) {
        return a + b;
    }

    public double restar(double a, double b) {
        return a - b;
    }

    public double multiplicar(double a, double b) {
        return a * b;
    }

    public double dividir(double a, double b) {
        if (b == 0) throw new IllegalArgumentException("No se puede dividir por cero");
        return a / b;
    }

    public double modulo(double a, double b) {
        return a % b;
    }

    public double cuadrado(double a) {
        return a * a;
    }
}
