<?php

class ClasseMagica {
    private $propriedades = [];

    public function __construct() {
        $this->propriedades = [
            'nome' => 'Exemplo',
            'valor' => 100,
            'ativo' => true
        ];
    }

    public function __get($nome) {
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        throw new Exception("Propriedade '$nome' não existe.");
    }

    public function __set($nome, $valor) {
        $this->propriedades[$nome] = $valor;
    }

    public function __isset($nome) {
        return isset($this->propriedades[$nome]);
    }

    public function __unset($nome) {
        unset($this->propriedades[$nome]);
    }

    public function __toString() {
        return "Classe Mágica com propriedades: " . json_encode($this->propriedades);
    }

    public function __invoke($parametro = null) {
        return "A classe foi invocada" . ($parametro ? " com parâmetro: $parametro" : "");
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();
echo $objeto->nome . "\n"; // Usando __get
$objeto->novo_valor = 42; // Usando __set
echo isset($objeto->ativo) ? "ativo existe\n" : "ativo não existe\n"; // Usando __isset
unset($objeto->valor); // Usando __unset
echo $objeto . "\n"; // Usando __toString
echo $objeto("teste"); // Usando __invoke