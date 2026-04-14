<?php
/**
 * Valida un correo electrónico.
 *
 * @param string $email El correo electrónico a validar.
 * @return bool true si el correo es válido, false en caso contrario.
 */
function validarEmail(string $email): bool
{
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// $email = "ejemplo@correo.com";
// if (validarEmail($email)) {
//     echo "El correo es válido.";
// } else {
//     echo "El correo no es válido.";
// }
