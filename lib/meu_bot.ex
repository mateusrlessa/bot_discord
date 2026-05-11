defmodule MeuBot do
  @moduledoc """
  Módulo principal com os processos supervisionados da aplicação.
  """

  def children do
    store_file = Application.get_env(:meu_bot, :store_file, "contacts.json")
    enable_consumer = Application.get_env(:meu_bot, :enable_consumer, true)

    base_children = [
      {MeuBot.Store, file: store_file}
    ]

    if enable_consumer, do: base_children ++ [MeuBot.Consumer], else: base_children
  end
end
