# Função que gera um histograma e salva em um arquivo com nome aleatório
gera_histograma <- function(dados = NULL, titulo = "Histograma", diretorio_saida = ".") {
  # Carrega a biblioteca gráfica se necessário
  if (!require(graphics)) {
    stop("A biblioteca 'graphics' é necessária")
  }
  
  # Se não forem fornecidos dados, gera dados aleatórios
  if (is.null(dados)) {
    dados <- rnorm(1000)  # Gerando 1000 números aleatórios com distribuição normal
  }
  
  # Gera um nome de arquivo aleatório
  nome_arquivo <- paste0(diretorio_saida, "/histograma_", 
                         format(Sys.time(), "%Y%m%d_%H%M%S_"), 
                         sample(10000:99999, 1), ".png")
  
  # Abre dispositivo PNG para salvar o gráfico
  png(nome_arquivo, width = 800, height = 600)
  
  # Cria o histograma
  hist(dados, 
       main = titulo,
       xlab = "Valores",
       ylab = "Frequência",
       col = "lightblue",
       border = "black")
  
  # Fecha o dispositivo gráfico
  dev.off()
  
  # Retorna o nome do arquivo salvo
  cat("Histograma salvo em:", nome_arquivo, "\n")
  return(nome_arquivo)
}

# Exemplo de uso:
# gera_histograma()
# gera_histograma(rnorm(500), "Meu Histograma Personalizado")