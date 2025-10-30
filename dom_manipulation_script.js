// Script para manipular o DOM e salvar em arquivo com nome aleatório

function generateRandomFileName(extension = 'txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return `${result}.${extension}`;
}

function manipulateDOMAndSave() {
    // Manipulação do DOM (funciona no navegador)
    if (typeof document !== 'undefined') {
        // Procurar por um elemento com ID específico ou criar um se não existir
        let element = document.getElementById('dynamic-text');
        if (!element) {
            // Criar um elemento se não existir
            element = document.createElement('div');
            element.id = 'dynamic-text';
            document.body.appendChild(element);
        }
        
        // Alterar o texto do elemento
        const newText = `Texto alterado em: ${new Date().toISOString()}`;
        element.textContent = newText;
        element.style.padding = '10px';
        element.style.backgroundColor = '#f0f0f0';
        element.style.border = '1px solid #ccc';
        
        console.log('Texto do elemento alterado para:', newText);
        
        // Para salvar o arquivo no navegador, precisamos de uma abordagem diferente
        try {
            // Gerar nome aleatório para o arquivo
            const fileName = generateRandomFileName('txt');
            
            // Criar conteúdo para o arquivo
            const content = `Conteúdo do elemento DOM:\n${newText}\n\nGerado em: ${new Date().toString()}`;
            
            // Criar e simular download no navegador
            const blob = new Blob([content], { type: 'text/plain' });
            const url = URL.createObjectURL(blob);
            const a = document.createElement('a');
            a.href = url;
            a.download = fileName;
            document.body.appendChild(a);
            a.click();
            document.body.removeChild(a);
            URL.revokeObjectURL(url);
            
            console.log(`Arquivo ${fileName} baixado com sucesso!`);
            return fileName;
        } catch (error) {
            console.error('Erro ao salvar arquivo no navegador:', error);
            return null;
        }
    } else {
        // Em ambiente Node.js
        console.log('Executando em ambiente Node.js - manipulação do DOM não é aplicável diretamente');
        
        // Simular manipulação de texto
        const simulatedDOMText = `Texto manipulado em: ${new Date().toISOString()}`;
        console.log('Texto simulado:', simulatedDOMText);
        
        // Salvar em arquivo
        try {
            const fs = require('fs');
            const path = require('path');
            
            // Gerar nome aleatório para o arquivo
            const fileName = generateRandomFileName('txt');
            const filePath = path.join(__dirname, fileName);
            
            // Criar conteúdo para o arquivo
            const content = `Conteúdo simulado do elemento DOM:\n${simulatedDOMText}\n\nGerado em: ${new Date().toString()}`;
            
            // Escrever arquivo
            fs.writeFileSync(filePath, content);
            
            console.log(`Arquivo ${fileName} criado com sucesso em: ${filePath}`);
            return fileName;
        } catch (error) {
            if (error.code === 'MODULE_NOT_FOUND') {
                console.log('Módulos fs e path não disponíveis (ambiente de navegador)');
                return null;
            } else {
                console.error('Erro ao salvar arquivo em Node.js:', error);
                return null;
            }
        }
    }
}

// Função para uso direto no navegador
function changeElementText(elementId, newText) {
    if (typeof document !== 'undefined') {
        const element = document.getElementById(elementId);
        if (element) {
            element.textContent = newText;
            return true;
        } else {
            console.error(`Elemento com ID '${elementId}' não encontrado`);
            return false;
        }
    }
    return false;
}

// Exportar funções para uso em módulos (Node.js)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        manipulateDOMAndSave,
        changeElementText,
        generateRandomFileName
    };
}

// Executar a função principal se o script for executado diretamente
if (typeof window === 'undefined' && typeof global !== 'undefined') {
    // Ambiente Node.js
    manipulateDOMAndSave();
} else if (typeof window !== 'undefined') {
    // Ambiente do navegador - a função estará disponível globalmente
    console.log('Script de manipulação DOM carregado. Use manipulateDOMAndSave() para executar a função principal.');
}