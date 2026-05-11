defmodule MeuBot.Consumer do
  @moduledoc """
  Consumidor Discord - despacha comandos via pattern matching.
  """

  use Nostrum.Consumer

  alias MeuBot.Commands
  alias Nostrum.Api.Message

  def handle_event({:MESSAGE_CREATE, msg, _ws_state}) do
    if !msg.author.bot && String.starts_with?(msg.content, "!") do
      msg.content
      |> String.trim()
      |> dispatch(msg)
      |> reply(msg.channel_id)
    end
  end

  def handle_event(_), do: :noop

  defp dispatch(content, msg) do
    parts = String.split(content, ~r/\s+/, trim: true)
    case parts do
      [cmd | args] -> handle(String.downcase(cmd), args, msg)
      _ -> nil
    end
  end

  defp handle("!ping", _args, _msg), do: Commands.ping()
  defp handle("!clima", [city | rest], _msg), do: Commands.clima(Enum.join([city | rest], " "))
  defp handle("!clima", _args, _msg), do: "Uso: !clima <cidade>"
  defp handle("!cep", [cep], _msg), do: Commands.cep(cep)
  defp handle("!cep", _args, _msg), do: "Uso: !cep <cep>"
  defp handle("!conv", [amt, from, to], _msg), do: Commands.converter(amt, from, to)
  defp handle("!conv", _args, _msg), do: "Uso: !conv <valor> <origem> <destino>"
  defp handle("!traduz", [lang | txt], _msg) when length(txt) >= 1, do: Commands.traduzir(lang, Enum.join(txt, " "))
  defp handle("!traduz", _args, _msg), do: "Uso: !traduz <idioma> <texto>"
  defp handle("!lembrar", args, msg) when length(args) >= 1, do: Commands.lembrar(msg.author.id, Enum.join(args, " "))
  defp handle("!lembrar", _args, _msg), do: "Uso: !lembrar <texto>"
  defp handle("!lembretes", _args, msg), do: Commands.lembretes(msg.author.id)
  defp handle("!curiosidade", [city | rest], _msg), do: Commands.curiosidade(Enum.join([city | rest], " "))
  defp handle("!curiosidade", _args, _msg), do: "Uso: !curiosidade <cidade>"
  defp handle(_cmd, _args, _msg), do: "Comando nao reconhecido: !ping, !clima, !cep, !conv, !traduz, !lembrar, !lembretes, !curiosidade"

  defp reply(nil, _ch_id), do: :ok
  defp reply(content, ch_id) when is_binary(content), do: Message.create(ch_id, content); :ok
end
