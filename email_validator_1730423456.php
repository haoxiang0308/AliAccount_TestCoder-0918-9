<?php
/**
 * Función para validar un correo electrónico
 * 
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Usar la función filter_var de PHP para validar el email
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// echo validarEmail("usuario@ejemplo.com") ? "Válido" : "Inválido";
// echo validarEmail("correo-no-valido") ? "Válido" : "Inválido";
?>