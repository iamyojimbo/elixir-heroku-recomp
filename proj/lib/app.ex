defmodule ElixirHerokuRecomp.Application do
  use Application

  def start(_type, _args) do
    app_version = 1
    IO.inspect("App starting: version #{app_version}")
    opts = [strategy: :one_for_one, name: ElixirHerokuRecomp.Supervisor]
    Supervisor.start_link([], opts)
  end
end
