defmodule McpServerTestingTest do
  use ExUnit.Case

  doctest McpServerTesting

  test "greets the world" do
    assert McpServerTesting.hello() == :world
  end
end
