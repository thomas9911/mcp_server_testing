defmodule McpServerTesting.Tools.Negate do
  @moduledoc """
  Negates a number. For instance this tool converts 123 into -123
  """

  use Hermes.Server.Component, type: :tool

  alias Hermes.Server.Response

  schema do
    field(:a, {:either, {:integer, :float}}, required: true)
  end

  @impl true
  def execute(%{a: a}, frame) do
    analysis = to_string(-a)
    {:reply, Response.text(Response.tool(), analysis), frame}
  end
end
