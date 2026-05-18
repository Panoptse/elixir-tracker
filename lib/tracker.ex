defmodule ElixirTracker do
  require Logger

  def track_event(event_type, user_id, metadata \\ %{}) do
    payload = %{
      event_type: event_type,
      user_id: user_id,
      metadata: metadata,
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601()
    }

    case HTTPoison.post(
      System.get_env("TRACKER_URL", "https://api.example.com/events"),
      Jason.encode!(payload),
      [{"Content-Type", "application/json"}]
    ) do
      {:ok, %{status_code: 200}} -> :ok
      {:ok, %{status_code: code}} -> {:error, "HTTP #{code}"}
      {:error, reason} -> {:error, reason}
    end
  end

  # SQL injection via string interpolation
  def find_user(conn, username) do
    query = "SELECT * FROM users WHERE name = '#{username}'"
    Ecto.Adapters.SQL.query!(conn, query)
  end
end