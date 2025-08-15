defmodule ElixirHerokuRecomp.MixProject do
  use Mix.Project

  def project do
    [
      app: :elixir_heroku_recomp,
      version: "0.1.0",
      elixir: "~> 1.15",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application do
    [
      mod: {ElixirHerokuRecomp.Application, []},
      extra_applications: [:logger, :runtime_tools, :crypto, :inets]
    ]
  end

  # Specifies your project dependencies.
  #
  # Type `mix help deps` for examples and options.
  defp deps do
    [{:jason, "~> 1.4"}]
  end
end
