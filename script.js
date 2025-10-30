// Função para gerar um nome de arquivo aleatório
function gerarNomeArquivoAleatorio() {
    const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let nome = '';
    for (let i = 0; i < 10; i++) {
        nome += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
    }
    return nome + '.txt';
}

// Função para salvar texto em arquivo
function salvarTextoEmArquivo(texto, nomeArquivo) {
    const blob = new Blob([texto], { type: 'text/plain' });
    const url = URL.createObjectURL(blob);
    
    const link = document.createElement('a');
    link.href = url;
    link.download = nomeArquivo;
    
    document.body.appendChild(link);
    link.click();
    
    document.body.removeChild(link);
    URL.revokeObjectURL(url);
}

// Função para manipular o DOM e alterar o texto de um elemento
function alterarTextoElemento() {
    // Altera o texto do elemento com ID 'titulo'
    const titulo = document.getElementById('titulo');
    if (titulo) {
        titulo.textContent = 'Título Alterado via JavaScript!';
        titulo.style.color = 'blue';
    }
    
    // Altera o texto do elemento com ID 'paragrafo'
    const paragrafo = document.getElementById('paragrafo');
    if (paragrafo) {
        paragrafo.textContent = 'Este texto foi alterado dinamicamente pelo script JavaScript!';
        paragrafo.style.fontWeight = 'bold';
    }
    
    // Gera um nome de arquivo aleatório
    const nomeArquivo = gerarNomeArquivoAleatorio();
    
    // Conteúdo a ser salvo no arquivo
    const conteudo = `Título: ${titulo ? titulo.textContent : 'Não encontrado'}\nParágrafo: ${paragrafo ? paragrafo.textContent : 'Não encontrado'}\nData: ${new Date().toLocaleString()}`;
    
    // Salva o conteúdo em um arquivo
    salvarTextoEmArquivo(conteudo, nomeArquivo);
    
    console.log(`Arquivo ${nomeArquivo} salvo com sucesso!`);
}

// Adiciona evento de clique ao botão
document.addEventListener('DOMContentLoaded', function() {
    const botao = document.getElementById('botao');
    if (botao) {
        botao.addEventListener('click', alterarTextoElemento);
    }
    
    // Também executa a função automaticamente ao carregar a página (opcional)
    // alterarTextoElemento();
});