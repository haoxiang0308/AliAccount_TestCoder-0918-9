package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan<- string, done chan<- bool) {
	// Simulate some work in the producer goroutine
	for i := 1; i <= 5; i++ {
		message := fmt.Sprintf("Message %d from producer goroutine", i)
		ch <- message
		time.Sleep(time.Millisecond * 500) // Simulate processing time
	}
	close(ch) // Close the channel when done producing
	done <- true
}

func consumer(ch <-chan string, results chan<- string) {
	var output string
	for message := range ch { // Read until channel is closed
		fmt.Printf("Received: %s\n", message)
		output += message + "\n"
	}
	results <- output
}

func main() {
	// Create channels for communication
	messages := make(chan string)
	done := make(chan bool)
	results := make(chan string)

	// Start the producer goroutine
	go producer(messages, done)

	// Start the consumer goroutine
	go consumer(messages, results)

	// Wait for the consumer to finish and get results
	output := <-results
	<-done // Wait for producer to finish

	// Generate a random filename
	rand.Seed(time.Now().UnixNano())
	randomName := fmt.Sprintf("output_%d.txt", rand.Intn(10000))

	// Write the output to the file
	err := os.WriteFile(randomName, []byte(output), 0644)
	if err != nil {
		fmt.Printf("Error writing to file: %v\n", err)
		return
	}

	fmt.Printf("Output saved to file: %s\n", randomName)
}