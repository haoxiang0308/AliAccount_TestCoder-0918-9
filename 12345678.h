#ifndef RECTANGULO_H
#define RECTANGULO_H

class Rectangulo {
private:
    double largo;
    double ancho;

public:
    // Constructor
    Rectangulo(double l = 0, double a = 0);

    // Métodos para calcular área y perímetro
    double area() const;
    double perimetro() const;

    // Métodos para obtener y establecer los valores
    void setLargo(double l);
    void setAncho(double a);
    double getLargo() const;
    double getAncho() const;
};

#endif // RECTANGULO_H