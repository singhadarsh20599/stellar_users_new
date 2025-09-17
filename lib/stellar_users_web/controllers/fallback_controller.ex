defmodule StellarUsersWeb.FallbackController do
  use StellarUsersWeb, :controller

  # Handles Ecto changeset errors
  def call(conn, {:error, %Ecto.Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> json(%{errors: changeset})
  end

  # Handles other errors
  def call(conn, {:error, reason}) do
    conn
    |> put_status(:bad_request)
    |> json(%{error: reason})
  end
end
#   @doc """
#   Creates a user.
