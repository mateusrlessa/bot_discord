defmodule MeuBotTest do
  use ExUnit.Case

  test "children/0 retorna lista de processos supervisionados" do
    assert is_list(MeuBot.children())
  end
end
