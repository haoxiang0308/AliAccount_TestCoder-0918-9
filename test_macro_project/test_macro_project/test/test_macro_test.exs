defmodule TestMacroTest do
  use ExUnit.Case
  doctest TestMacro

  test "greets the world" do
    assert TestMacro.hello() == :world
  end
end
