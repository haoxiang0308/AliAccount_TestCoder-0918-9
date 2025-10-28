# Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of String
  end

  # Add an item to the back of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the item from the front of the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the item at the front of the queue without removing it
  def peek : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Return the size of the queue
  def size : Int32
    @queue.size
  end

  # Display all items in the queue
  def display
    puts @queue.join(" -> ")
  end
end

# Example usage:
# crystal_queue = Crystal.new
# crystal_queue.enqueue("First")
# crystal_queue.enqueue("Second")
# crystal_queue.enqueue("Third")
# crystal_queue.display # Output: First -> Second -> Third
# puts crystal_queue.dequeue # Output: First
# puts crystal_queue.size # Output: 2