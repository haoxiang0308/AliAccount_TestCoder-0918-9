package main

import (
"fmt"
"math/rand"
"os"
"time"
)

func main() {
rand.Seed(time.Now().UnixNano())
var slice []int

// Adding elements to the slice
for i := 0; i < 5; i++ {
element := rand.Intn(100) // Random number between 0 and 99
slice = append(slice, element)
fmt.Printf("Added element: %d\n", element)
}

fmt.Printf("Final slice: %v\n", slice)

// Generate random filename
randomName := fmt.Sprintf("%d.go", rand.Intn(1000000))

// Write the code to the random file
content := `package main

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
}`

err := os.WriteFile(randomName, []byte(content), 0644)
if err != nil {
fmt.Printf("Error writing file: %v\\n", err)
os.Exit(1)
}

fmt.Printf("Code saved to file: %s\\n", randomName)
}
