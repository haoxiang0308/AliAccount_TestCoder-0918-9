#include "rectangulo.h"

// Constructor
Rectangulo::Rectangulo(double l, double a) : largo(l), ancho(a) {}

// Método para calcular el área
double Rectangulo::area() const {
    return largo * ancho;
}

// Método para calcular el perímetro
double Rectangulo::perimetro() const {
    return 2 * (largo + ancho);
}

// Métodos para establecer valores
void Rectangulo::setLargo(double l) {
    largo = l;
}

void Rectangulo::setAncho(double a) {
    ancho = a;
}

// Métodos para obtener valores
double Rectangulo::getLargo() const {
    return largo;
}

double Rectangulo::getAncho() const {
    return ancho;
}