defmodule StellarUsersWeb.ChangesetView do
  use StellarUsersWeb, :html

  # Agar tumne render functions likhe hain to yaha daal do
  def render("error.json", %{changeset: changeset}) do
    # Changeset errors ko readable banane ke liye
    %{errors: translate_errors(changeset)}
  end

  defp translate_errors(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
      Enum.reduce(opts, msg, fn {key, value}, acc ->
        String.replace(acc, "%{#{key}}", to_string(value))
      end)
    end)
  end
end
