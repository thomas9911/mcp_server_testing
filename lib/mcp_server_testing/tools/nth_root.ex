defmodule McpServerTesting.Tools.NthRoot do
  @moduledoc """
  Calculates nth root of a
  """

  use Hermes.Server.Component, type: :tool

  alias Hermes.Server.Response

  schema do
    field(:a, {:either, {:integer, :float}}, required: true)
    field(:n, {:either, {{:integer, {:gt, 0}}, {:float, {:gt, 0.0}}}}, required: true)
  end

  @impl true
  def execute(%{a: a, n: n}, frame) do
    analysis = to_string(:math.pow(a, 1 / n))
    {:reply, Response.text(Response.tool(), analysis), frame}
  end
end
