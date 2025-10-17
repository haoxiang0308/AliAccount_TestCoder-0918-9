# A simple queue implementation in Crystal
class CrystalQueue(T)
  def initialize
    @queue = [] of T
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

  # String representation of the queue
  def to_s : String
    @queue.to_s
  end
end

# Example usage:
# queue = CrystalQueue(Int32).new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# puts queue.dequeue # => 1
# puts queue.peek    # => 2
# puts queue.size    # => 2