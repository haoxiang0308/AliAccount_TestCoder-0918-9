defmodule ConcurrencyDemo do
  @moduledoc """
  Demonstrates Elixir's concurrency features using processes
  """

  @doc """
  Creates multiple processes that run concurrently
  """
  def run_concurrent_processes do
    # Create a list of tasks to run concurrently
    tasks = 1..5

    # Spawn processes to run concurrently
    processes = 
      tasks
      |> Enum.map(fn task_num ->
        spawn(fn -> 
          process_work(task_num) 
        end)
      end)

    # Wait for all processes to complete
    processes
    |> Enum.each(fn pid ->
      ref = Process.monitor(pid)
      receive do
        {:DOWN, ^ref, :process, ^pid, _reason} -> :ok
      after
        10_000 -> 
          IO.puts("Process #{inspect(pid)} didn't finish in time")
      end
    end)
  end

  @doc """
  Simulates work in a process
  """
  defp process_work(task_num) do
    # Simulate some work with random delay
    delay = :rand.uniform(3000)
    IO.puts("Process #{task_num} starting work (sleeping for #{delay}ms)...")
    
    :timer.sleep(delay)
    
    IO.puts("Process #{task_num} completed work!")
    
    # Return a result
    {:result, task_num, delay}
  end

  @doc """
  Demonstrates message passing between processes
  """
  def message_passing_demo do
    parent = self()

    # Spawn a process that sends a message back
    spawn(fn ->
      # Simulate some work
      :timer.sleep(1000)
      send(parent, {:work_done, "Hello from child process!"})
    end)

    # Wait for the message
    receive do
      {:work_done, message} ->
        IO.puts("Received message: #{message}")
    after
      5000 ->
        IO.puts("Timeout: No message received")
    end
  end

  @doc """
  Creates processes with links for error propagation
  """
  def linked_processes_demo do
    trap_flag = Process.flag(:trap_exit, true)

    # Spawn a linked process
    pid = spawn_link(fn ->
      :timer.sleep(1000)
      # This will cause the linked process to exit
      exit(:normal)
    end)

    receive do
      {:EXIT, ^pid, reason} ->
        IO.puts("Linked process exited with reason: #{reason}")
    after
      5000 ->
        IO.puts("No exit message received")
    end

    Process.flag(:trap_exit, trap_flag)
  end

  @doc """
  Runs all concurrency demonstrations
  """
  def run_all do
    IO.puts("=== Starting concurrent processes demo ===")
    run_concurrent_processes()
    
    IO.puts("\n=== Starting message passing demo ===")
    message_passing_demo()
    
    IO.puts("\n=== Starting linked processes demo ===")
    linked_processes_demo()
    
    IO.puts("\n=== All demos completed ===")
  end
end

# Run the demonstration
ConcurrencyDemo.run_all()