<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico para definir propriedades
    public function __set($nome, $valor)
    {
        echo "Definindo propriedade: $nome = $valor\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico para obter propriedades
    public function __get($nome)
    {
        echo "Acessando propriedade: $nome\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        return null;
    }

    // Método mágico para verificar se uma propriedade existe
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico para apagar uma propriedade
    public function __unset($nome)
    {
        echo "Apagando propriedade: $nome\n";
        unset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando o objeto é convertido para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com " . count($this->propriedades) . " propriedades.";
    }

    // Método mágico chamado quando o objeto é chamado como uma função
    public function __invoke($parametro = null)
    {
        echo "Objeto invocado como função com parâmetro: $parametro\n";
        return "Resultado da invocação";
    }

    // Método mágico chamado quando o método não existe
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método '$nome' com argumentos: " . implode(", ", $argumentos) . "\n";
        return "Método mágico chamado";
    }

    // Método mágico estático chamado quando o método estático não existe
    public static function __callStatic($nome, $argumentos)
    {
        echo "Tentando chamar o método estático '$nome' com argumentos: " . implode(", ", $argumentos) . "\n";
        return "Método estático mágico chamado";
    }

    // Método mágico chamado na serialização
    public function __sleep()
    {
        echo "Preparando para serializar o objeto\n";
        return array_keys($this->propriedades);
    }

    // Método mágico chamado após a desserialização
    public function __wakeup()
    {
        echo "Objeto desserializado\n";
        $this->propriedades = $this->propriedades ?? [];
    }

    // Método mágico chamado na clonagem
    public function __clone()
    {
        echo "Clonando o objeto\n";
        $this->propriedades = unserialize(serialize($this->propriedades));
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

// Usando __set e __get
$objeto->nome = "Exemplo";
echo $objeto->nome . "\n";

// Usando __isset
var_dump(isset($objeto->nome));

// Usando __unset
unset($objeto->nome);
var_dump(isset($objeto->nome));

// Usando __toString
echo $objeto . "\n";

// Usando __invoke
$resultado = $objeto("parâmetro de teste");
echo $resultado . "\n";

// Usando __call
$resultado = $objeto->metodoInexistente("arg1", "arg2");
echo $resultado . "\n";

// Usando __callStatic
$resultado = ClasseMagica::metodoEstaticoInexistente("arg1", "arg2");
echo $resultado . "\n";