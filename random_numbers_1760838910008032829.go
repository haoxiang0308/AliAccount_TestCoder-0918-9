package main

import (
	"fmt"
	"time"
)

func printNumbers(ch chan int, start int, end int) {
	for i := start; i <= end; i++ {
		ch <- i
	}
	close(ch)
}

func main() {
	ch := make(chan int)
	
	// Start a goroutine to send numbers 1 to 10 to the channel
	go printNumbers(ch, 1, 10)
	
	// Receive and print numbers from the channel
	for num := range ch {
		fmt.Println(num)
		time.Sleep(100 * time.Millisecond) // Small delay to see the output clearly
	}
}