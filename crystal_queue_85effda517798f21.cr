# Crystal class for managing a queue
class CrystalQueue(T)
  def initialize
    @queue = Array(T).new
  end

  # Add an element to the back of the queue
  def enqueue(element : T)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @queue.shift
  end

  # Return the front element without removing it
  def peek : T?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear the queue
  def clear : Nil
    @queue.clear
  end

  # Convert the queue to a string representation
  def to_s : String
    @queue.to_s
  end
end

# Example usage
puts "Creating a Crystal queue for integers..."
queue = CrystalQueue(Int32).new

puts "Adding elements to the queue: 10, 20, 30"
queue.enqueue(10)
queue.enqueue(20)
queue.enqueue(30)

puts "Queue size: #{queue.size}"
puts "Front element: #{queue.peek}"
puts "Queue contents: #{queue.to_s}"

puts "Dequeue an element: #{queue.dequeue}"
puts "Queue size after dequeue: #{queue.size}"
puts "Queue contents: #{queue.to_s}"

puts "Dequeue another element: #{queue.dequeue}"
puts "Queue contents: #{queue.to_s}"

puts "Is queue empty? #{queue.empty?}"

puts "Dequeue last element: #{queue.dequeue}"
puts "Is queue empty now? #{queue.empty?}"

puts "Try to dequeue from empty queue: #{queue.dequeue}"