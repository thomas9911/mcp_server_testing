defmodule McpServerTesting.MixProject do
  use Mix.Project

  def project do
    [
      app: :mcp_server_testing,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger],
      mod: {McpServerTesting.Application, []}
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:hermes_mcp, "~> 0.13.0"},
      {:plug, "~> 1.18"},
      {:styler, "~> 1.6", only: [:dev], runtime: false},
      {:bandit, "~> 1.7"}
    ]
  end
end
