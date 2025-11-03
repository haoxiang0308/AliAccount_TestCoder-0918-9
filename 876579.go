package main

import (
"fmt"
"math/rand"
"time"
)

func main() {
rand.Seed(time.Now().UnixNano())
var slice []int

// Adding elements to the slice
for i := 0; i < 5; i++ {
element := rand.Intn(100) // Random number between 0 and 99
slice = append(slice, element)
fmt.Printf("Added element: %d\\n", element)
}

fmt.Printf("Final slice: %%v\\n", slice)
}