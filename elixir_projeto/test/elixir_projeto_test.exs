defmodule ElixirProjetoTest do
  use ExUnit.Case
  doctest ElixirProjeto

  test "greets the world" do
    assert ElixirProjeto.hello() == :world
  end
end
