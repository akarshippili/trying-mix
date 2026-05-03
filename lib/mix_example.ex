defmodule MixExample do

  use Application
  alias UUID
  def start(_start_type, start_args) do
    IO.puts("Starting the application... with args: #{inspect(start_args)}")
    Supervisor.start_link([
        # Add workers and child supervisors to the supervision tree
        # worker(MixExample.Worker, [arg1, arg2, arg3]),
        # hello world worker
        {Task, fn -> MixExample.hello() end}
    ], strategy: :one_for_one)
  end

  @moduledoc """
  Documentation for `MixExample`.
  """

  @doc """
  Hello world.
  """
  def hello do
    x = :world
    IO.puts("Hello, #{x}!, I am a worker process with id #{UUID.uuid4()}.")
  end
end
