defmodule ElixirTracker.MixProject do
  use Mix.Project

  def project do
    [
      app: :elixir_tracker,
      version: "0.1.0",
      elixir: "~> 1.14",
      deps: deps()
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      {:plug_cowboy, "~> 2.6"},
      {:jason, "~> 1.4"},
      {:httpoison, "~> 2.0"},
      {:risenexa_tracking, "~> 0.1.0"}
    ]
  end
end