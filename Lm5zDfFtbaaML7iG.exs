# Exemplo de uso de processos em Elixir para concorrência
# Este arquivo demonstra como criar e gerenciar processos concorrentes em Elixir

defmodule ConcorrenciaElixir do
  # Função que será executada em um processo separado
  def worker(nome, vezes \\ 5) do
    Enum.each(1..vezes, fn i ->
      IO.puts("#{nome} - Iteração #{i}")
      :timer.sleep(1000) # Espera 1 segundo entre iterações
    end)
    IO.puts("#{nome} finalizado!")
  end

  # Função para demonstrar envio e recepção de mensagens entre processos
  def receiver(nome) do
    receive do
      {:msg, conteudo} ->
        IO.puts("Processo #{nome} recebeu a mensagem: #{conteudo}")
        receiver(nome) # Recursão para continuar recebendo mensagens
      :stop ->
        IO.puts("Processo #{nome} parando...")
    after
      5000 -> # Timeout de 5 segundos
        IO.puts("Processo #{nome} não recebeu mensagens por 5 segundos")
    end
  end

  # Função principal para demonstrar concorrência
  def exemplo_concorrencia do
    IO.puts("Iniciando exemplo de concorrência em Elixir...")

    # Criando processos concorrentes usando spawn
    pid1 = spawn(__MODULE__, :worker, ["Processo-1", 3])
    pid2 = spawn(__MODULE__, :worker, ["Processo-2", 3])
    pid3 = spawn(__MODULE__, :worker, ["Processo-3", 3])

    # Criando processos para receber mensagens
    receiver_pid = spawn(__MODULE__, :receiver, ["Receiver-1"])

    # Enviando mensagens para o processo receptor
    send(receiver_pid, {:msg, "Olá do processo principal!"})
    send(receiver_pid, {:msg, "Outra mensagem!"})

    # Aguardando os processos finalizarem
    Process.sleep(5000) # Espera 5 segundos para ver os resultados

    # Enviando mensagem para parar o receptor
    send(receiver_pid, :stop)

    IO.puts("Exemplo de concorrência finalizado!")
  end

  # Exemplo adicional usando Task para facilitar a concorrência
  def exemplo_com_task do
    IO.puts("\\nIniciando exemplo com Task...")

    # Criando tarefas concorrentes
    task1 = Task.async(fn -> worker("Task-1", 2) end)
    task2 = Task.async(fn -> worker("Task-2", 2) end)
    task3 = Task.async(fn -> worker("Task-3", 2) end)

    # Aguardando todas as tarefas finalizarem
    Task.await(task1)
    Task.await(task2)
    Task.await(task3)

    IO.puts("Todas as tarefas finalizadas!")
  end
end

# Executando os exemplos
ConcorrenciaElixir.exemplo_concorrencia()
ConcorrenciaElixir.exemplo_com_task()