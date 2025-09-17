defmodule StellarUsersWeb.UserJSON do
  def index(%{users: users}) do
    %{data: Enum.map(users, &user_json/1)}
  end

  def show(%{user: user}), do: %{data: user_json(user)}

  defp user_json(user) do
    %{
      id: user.id,
      name: user.name,
      email: user.email,
      age: user.age,
      phone: user.phone,
      address: user.address,
      inserted_at: user.inserted_at
    }
  end
end
