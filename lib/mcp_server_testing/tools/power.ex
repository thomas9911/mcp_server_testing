defmodule McpServerTesting.Tools.Power do
  @moduledoc """
  Calculates a to the power of b
  """

  use Hermes.Server.Component, type: :tool

  alias Hermes.Server.Response

  schema do
    field(:a, {:either, {:integer, :float}}, required: true)
    field(:b, {:either, {:integer, :float}}, required: true)
  end

  @impl true
  def execute(%{a: a, b: b}, frame) do
    analysis = to_string(:math.pow(a, b))
    {:reply, Response.text(Response.tool(), analysis), frame}
  end
end
