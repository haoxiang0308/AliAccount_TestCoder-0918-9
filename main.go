package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, count int) {
	for i := 1; i <= count; i++ {
		message := fmt.Sprintf("Mensagem %d de uma goroutine produtora\n", i)
		ch <- message
		time.Sleep(time.Millisecond * 500) // Simular algum trabalho
	}
	close(ch)
}

func consumer(ch <-chan string, results chan<- string) {
	var allMessages string
	for message := range ch {
		fmt.Printf("Recebido: %s", message)
		allMessages += message
	}
	results <- allMessages
}

func generateRandomFileName() string {
	rand.Seed(time.Now().UnixNano())
	b := make([]byte, 10)
	for i := range b {
		b[i] = byte('a' + rand.Intn(26))
	}
	return fmt.Sprintf("/workspace/arquivo_%s.txt", string(b))
}

func main() {
	// Canal para comunicação entre goroutines
	messages := make(chan string, 5)
	results := make(chan string, 1)

	// Iniciar goroutine produtora
	go producer(messages, 5)

	// Iniciar goroutine consumidora
	go consumer(messages, results)

	// Receber resultados
	allMessages := <-results

	// Gerar nome aleatório para o arquivo
	fileName := generateRandomFileName()

	// Salvar no arquivo
	err := os.WriteFile(fileName, []byte(allMessages), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever arquivo: %v\n", err)
		return
	}

	fmt.Printf("Dados salvos no arquivo: %s\n", fileName)
}