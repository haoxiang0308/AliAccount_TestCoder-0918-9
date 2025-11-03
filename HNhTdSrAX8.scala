// Scala trait with both abstract and concrete methods
trait Animal {
  // Abstract methods (no implementation)
  def name: String
  def makeSound(): String
  def eat(food: String): Unit
  
  // Concrete method (with implementation)
  def sleep(): Unit = {
    println(s"${this.name} is sleeping...")
  }
  
  // Another concrete method
  def move(): String = {
    "The animal is moving"
  }
}

// Example implementation of the trait
class Dog(val name: String) extends Animal {
  def makeSound(): String = "Woof!"
  
  def eat(food: String): Unit = {
    println(s"$name is eating $food")
  }
}