defmodule MeuBot.Store do
  @moduledoc """
  GenServer para persistência de dados em JSON.
  """

  use GenServer

  def start_link(opts) do
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  def remember(user_id, note) do
    GenServer.call(__MODULE__, {:remember, to_string(user_id), note})
  end

  def reminders(user_id) do
    GenServer.call(__MODULE__, {:reminders, to_string(user_id)})
  end

  @impl true
  def init(opts) do
    file = Keyword.fetch!(opts, :file)
    data = load_file(file)
    {:ok, %{file: file, data: data}}
  end

  @impl true
  def handle_call({:remember, user_id, note}, _from, %{file: file, data: data} = state) do
    notes = Map.get(data, user_id, [])
    new_data = Map.put(data, user_id, [note | notes])
    save_file(file, new_data)
    {:reply, :ok, %{state | data: new_data}}
  end

  @impl true
  def handle_call({:reminders, user_id}, _from, %{data: data} = state) do
    notes = data |> Map.get(user_id, []) |> Enum.reverse()
    {:reply, notes, state}
  end

  defp load_file(file) do
    if File.exists?(file) do
      File.read!(file) |> Jason.decode!() |> Map.new(fn {k, v} -> {k, v} end)
    else
      %{}
    end
  rescue
    _ -> %{}
  end

  defp save_file(file, data) do
    File.write!(file, Jason.encode!(data, pretty: true))
  end
end
