defmodule Mix.Tasks.Hello do
  use Mix.Task

  @shortdoc "Prints hello world"
  def run(_) do
    IO.puts("hello world")
  end
end
