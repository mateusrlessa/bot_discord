defmodule MeuBot.ApiClient do
  @moduledoc """
  Cliente HTTP com Tesla para integração com APIs REST.
  """

  def get_json(url, query \\ []) do
    client = Tesla.client([Tesla.Middleware.JSON], Tesla.Adapter.Hackney)
    
    case Tesla.get(client, url, query: query) do
      {:ok, %Tesla.Env{status: status, body: body}} when status in 200..299 -> {:ok, body}
      {:ok, %Tesla.Env{status: status}} -> {:error, status}
      {:error, reason} -> {:error, reason}
    end
  end

  def get_text(url) do
    client = Tesla.client([], Tesla.Adapter.Hackney)
    
    case Tesla.get(client, url) do
      {:ok, %Tesla.Env{status: status, body: body}} when status in 200..299 -> {:ok, to_string(body)}
      {:ok, %Tesla.Env{status: status}} -> {:error, status}
      {:error, reason} -> {:error, reason}
    end
  end
end
