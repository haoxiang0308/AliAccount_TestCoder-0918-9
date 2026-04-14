#ifndef RECTANGLE_H
#define RECTANGLE_H

class Rectangle {
private:
    double width;
    double height;

public:
    // Constructor
    Rectangle(double w, double h) : width(w), height(h) {}

    // Método para calcular el área
    double area() const {
        return width * height;
    }

    // Método para calcular el perímetro
    double perimeter() const {
        return 2 * (width + height);
    }

    // Getters y setters
    double getWidth() const { return width; }
    double getHeight() const { return height; }

    void setWidth(double w) { width = w; }
    void setHeight(double h) { height = h; }
};

#endif // RECTANGLE_H
