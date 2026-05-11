defmodule MeuBot.Commands do
  @moduledoc """
  Implementação dos 7 comandos do bot Discord.
  """

  alias MeuBot.ApiClient
  alias MeuBot.Store

  # !ping - sem parâmetro
  def ping do
    case ApiClient.get_text("https://api.github.com/zen") do
      {:ok, _} -> "pong! Estou online."
      {:error, _} -> "pong! Estou online."
    end
  end

  # !clima <cidade> - um parâmetro
  def clima(city) do
    with {:ok, geo_data} <- ApiClient.get_json("https://geocoding-api.open-meteo.com/v1/search", name: String.trim(city), count: 1),
         results when is_list(results) <- geo_data["results"],
         [location | _] <- results,
         lat <- location["latitude"],
         lon <- location["longitude"],
         {:ok, weather} <- ApiClient.get_json("https://api.open-meteo.com/v1/forecast", latitude: lat, longitude: lon, current: "temperature_2m,relative_humidity_2m"),
         current when is_map(current) <- weather["current"] do
      temp = current["temperature_2m"]
      humidity = current["relative_humidity_2m"]
      "Temperatura em #{String.trim(city)}: #{temp}°C, Umidade: #{humidity}%"
    else
      _ -> "Erro ao buscar clima de #{String.trim(city)}."
    end
  end

  # !cep <cep> - um parâmetro
  def cep(raw_cep) do
    cep = raw_cep |> String.trim() |> String.replace(~r/\D/, "")
    
    if String.length(cep) != 8 do
      "CEP invalido. Use 8 digitos."
    else
      case ApiClient.get_json("https://viacep.com.br/ws/#{cep}/json/") do
        {:ok, body} ->
          if body["erro"] do
            "CEP nao encontrado."
          else
            "Endereco: #{body["logradouro"]} - #{body["bairro"]} - #{body["localidade"]}, #{body["uf"]}"
          end
        {:error, _} -> "Erro ao consultar CEP."
      end
    end
  end

  # !conv <valor> <moeda_origem> <moeda_destino> - dois ou mais parâmetros
  def converter(amount_str, from_currency, to_currency) do
    from = String.upcase(String.trim(from_currency))
    to = String.upcase(String.trim(to_currency))
    
    case Float.parse(String.trim(amount_str)) do
      {amount, ""} ->
        with {:ok, body} <- ApiClient.get_json("https://api.exchangerate-api.com/v4/latest/#{from}"),
             rate when is_number(rate) <- body["rates"][to] do
          result = Float.round(amount * rate, 2)
          "#{amount} #{from} = #{result} #{to}"
        else
          _ -> "Erro na conversao de moedas."
        end
      _ -> "Valor invalido para conversao."
    end
  end

  # !traduz <idioma> <texto> - dois ou mais parâmetros
  def traduzir(target_lang, text) do
    lang = target_lang |> String.trim() |> String.downcase()
    txt = String.trim(text)
    
    case ApiClient.get_json("https://api.mymemory.translated.net/get", q: txt, langpair: "pt|#{lang}") do
      {:ok, body} ->
        translated = body["responseData"]["translatedText"]
        if translated && translated != "" do
          "Traducao: #{translated}"
        else
          "Erro na traducao."
        end
      {:error, _} -> "Erro ao traduzir."
    end
  end

  # !lembrar <texto> - persistência JSON
  def lembrar(user_id, text) do
    note = String.trim(text)
    if note == "" do
      "Uso: !lembrar <seu texto>"
    else
      case Store.remember(user_id, note) do
        :ok -> "Anotacao salva: #{note}"
        _ -> "Erro ao salvar."
      end
    end
  end

  # !lembretes - persistência JSON
  def lembretes(user_id) do
    case Store.reminders(user_id) do
      [] -> "Voce nao tem anotacoes."
      notes -> "Anotacoes: #{Enum.join(notes, ", ")}"
    end
  end

  def curiosidade(city) do
    with {:ok, geo_data} <- ApiClient.get_json("https://geocoding-api.open-meteo.com/v1/search", name: String.trim(city), count: 1),
         [location | _] <- geo_data["results"],
         country_code when is_binary(country_code) <- location["country_code"],
         {:ok, country_data} <- ApiClient.get_json("https://restcountries.com/v3.1/alpha/#{country_code}"),
         [country | _] <- country_data,
         capital <- List.first(country["capital"], "desconhecida") do
      "#{String.trim(city)} fica em #{country["name"]["common"]}. Capital: #{capital}"
    else
      _ -> "Erro ao buscar curiosidade."
    end
  end
end
