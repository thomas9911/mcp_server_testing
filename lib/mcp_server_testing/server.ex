defmodule McpServerTesting.Server do
  @moduledoc false

  use Hermes.Server

  require Logger

  @impl true
  def server_info do
    %{"name" => "Spooky MCP Server", "version" => "1.0.0"}
  end

  @impl true
  def server_capabilities do
    %{"tools" => %{}}
  end

  @impl true
  def supported_protocol_versions do
    ["2025-03-26", "2024-10-07", "2024-05-11"]
  end

  component(McpServerTesting.Tools.Add)
  component(McpServerTesting.Tools.Divide)
  component(McpServerTesting.Tools.Multiply)
  component(McpServerTesting.Tools.Negate)
  component(McpServerTesting.Tools.NthRoot)
  component(McpServerTesting.Tools.Power)

  @impl true
  def init(client_info, frame) do
    Logger.info("We had the client_info: #{inspect(client_info)}")
    {:ok, assign(frame, counter: 0)}
  end
end
