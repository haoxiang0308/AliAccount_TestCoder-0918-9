-- Función para calcular el volumen de una esfera
-- V = (4/3) * π * r³

function calcularVolumenEsfera(radio)
    local pi = math.pi
    local volumen = (4/3) * pi * math.pow(radio, 3)
    return volumen
end

-- Ejemplo de uso
-- local radio = 5
-- print("El volumen de la esfera es: " .. calcularVolumenEsfera(radio))
