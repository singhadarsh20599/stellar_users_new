defmodule StellarUsersWeb.Api.UserJSON do
  alias StellarUsers.Accounts.User

  # List of users → /api/users
  def index(%{users: users}) do
    %{data: Enum.map(users, &data/1)}
  end

  # Single user → /api/users/:id
  def show(%{user: user}) do
    %{data: data(user)}
  end

  # Helper function to format a single user
  defp data(%User{} = user) do
    %{
      id: user.id,       # ✅ include user ID
      name: user.name,
      email: user.email
    }
  end
end


  #   @doc """
  #   Renders a list of users.
  #
  #   ## Examples
  #
  #       iex> render(UsersWeb.UserJSON, "index.json", %{users: users})
  #       %{data: [%{id: 1, name: "User1"}, %{id: 2, name: "User2"}]}
  #
  #   """
  #   def index(%{users: users}) do
  #     %{data: Enum.map(users, &user_json/1)}
  #   end
  #
  #   @doc """
  #   Renders a single user.
  #
  #   ## Examples
  #
  #       iex> render(UsersWeb.UserJSON, "show.json", %{user: user})
  #       %{data: %{id: 1, name: "User1"}}
  #
  #   """
  #   def show(%{user: user}), do: %{data: user_json(user
  #   defp user_json(user) do
  #     %{
  #       id: user.id,
  #       name: user.name,
  #       email: user.email,
  #       age: user.age,
  #       phone: user.phone,
  #       address: user.address,
  #       inserted_at: user.inserted_at
  #     }
  #   end
# end
# end
# end
# end
#   @doc """
#   Deletes a user.
#   ## Examples
#       iex> delete_user(user)
#       {:ok, %User{}}
#       iex> delete_user(user)
#       {:error, %Ecto.Changeset{}}
#   """
#   def delete_user(%User{} = user) do
#     Repo.delete(user)
#   end
# end
#   @doc """
#   Updates a user.
#   ## Examples
#       iex> update_user(user, %{field: new_value})
#       {:ok, %User{}}
#       iex> update_user(user, %{field: bad_value})
#       {:error, %Ecto.Changeset{}}
#   """
#   def update_user(%User{} = user,
#     attrs
#   ) do
#     user
#     |> User.changeset(attrs)
#     |> Repo.update()
#   end
#   @doc """
#   Creates a user.
#   ## Examples
#       iex> create_user(%{field: value
#       {:ok, %User{}}
#       iex> create_user(%{field: bad_value})
#       {:error, %Ecto.Changeset{}}
#   """
#   def create_user(attrs \\ %{}) do
#     %User{}
#     |> User.changeset(attrs)
#     |> Repo.insert()
#   end
#   @doc """
#   Gets a single user.
#   Raises `Ecto.NoResultsError` if the User does not exist.
#   ## Examples
#       iex> get_user!(123)
#       %User{}
#       iex> get_user!(456)
#       ** (Ecto.NoResultsError)
#   """
#   def get_user!(id), do: Repo.get!(User, id)
# end

# end
# end
# end
# end
#   end
#   @doc """
#   Creates a user.

#   ## Examples
#       iex> create_user(%{field: value

#       {:ok, %User{}}
#       iex> create_user(%{field: bad_value})
#       {:error, %Ecto.Changeset{}}
#   """
#   def create_user(attrs) do
#     %User{}
#     |> User.changeset(attrs)
#     |> Repo.insert()
#   end
#   @doc """
#   Gets a single user.
#   Raises `Ecto.NoResultsError` if the User does not exist.
#   ## Examples
#       iex> get_user!(123)
#       %User{}
#       iex> get_user!(456)
#       ** (Ecto.NoResultsError)
#   """
#   def get_user!(id), do: Repo.get!(User, id)
#   @doc """
#   Lists all users.
#   ## Examples
#       iex> list_users()
#       [%User{}, ...]
#   """
#   def list_users do
#     Repo.all(User)
#   end
# end
# end
# end
# end
#   end
#   @doc """

#   Gets a single user.
#   Raises `Ecto.NoResultsError` if the User does not exist.
#   ## Examples
#       iex> get_user!(123)
#       %User{}
#       iex> get_user!(456)
#       ** (Ecto.NoResultsError)
#   """
#   def get_user!(id), do: Repo.get!(User, id)
#   @doc """
#   Lists all users.
#   ## Examples
#       iex> list_users()
#       [%User{}, ...]
#   """
#   def list_users do

#     Repo.all(User)
#   end
# end
# end
# end
# end
#   end
#   @doc """
#   Lists all users.
#   ## Examples
#       iex> list_users()
#       [%User{}, ...]
#   """
#   def list_users do

#     Repo.all(User)
#   end
# end
# end
# end
# end

#   @doc """
#   Creates a user.
#
#   ## Examples
#       iex> create_user(%{field: value

#       {:ok, %User{}}
#       iex> create_user(%{field: bad_value})
#       {:error, %Ecto.Changeset{}}
#   """
#   def create_user(attrs) do

#     %User{}

#     |> User.changeset(attrs)
#     |> Repo.insert()
#   end
#   @doc """
#   Gets a single user.
#   Raises `Ecto.NoResultsError` if the User does not exist.
#   ## Examples
#       iex> get_user!(123)
#       %User{}
#       iex> get_user!(456)
#       ** (Ecto.NoResultsError)
#   """
#   def get_user!(id), do: Repo.get!(User, id)
#   @doc """
#   Lists all users.
#   ## Examples
#       iex> list_users()
#       [%User{}, ...]
#   """
#   def list_users do
#     Repo.all(User)
#   end
# end
# end
# end
# end
#   end
#   @doc """
#   Gets a single user.
#   Raises `Ecto.NoResultsError` if the User does not exist.
#   ## Examples
#       iex> get_user!(123)
#       %User{}
#       iex> get_user!(456)
#       ** (Ecto.NoResultsError)
#   """
#   def get_user!(id), do: Repo.get!(User, id)
