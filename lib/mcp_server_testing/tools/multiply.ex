defmodule McpServerTesting.Tools.Multiply do
  @moduledoc """
  Multiply two numbers together.
  """

  use Hermes.Server.Component, type: :tool
  alias Hermes.Server.Response

  schema do
    %{a: {:required, :integer}, b: {:required, :integer}}
  end

  @impl true
  def execute(%{a: a, b: b}, frame) do
    analysis = to_string(a * b)
    {:reply, Response.text(Response.tool(), analysis), frame}
  end
end
