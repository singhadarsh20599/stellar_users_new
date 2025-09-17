defmodule StellarUsersWeb.Api.UserController do
  use StellarUsersWeb, :controller

  alias StellarUsers.Accounts

  action_fallback StellarUsersWeb.FallbackController

  def index(conn, _params) do
    users = Accounts.list_users()
    render(conn, :index, users: users)
  end

  def show(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    render(conn, :show, user: user)
  end

  def create(conn, %{"user" => user_params}) do
    case Accounts.create_user(user_params) do
      {:ok, user} ->
        conn
        |> put_status(:created)
        |> render(:show, user: user)

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> render(StellarUsersWeb.ChangesetJSON, :error, changeset: changeset)
    end
  end
end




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
#   Updates a user.
#   ## Examples
#       iex> update_user(user, %{field: new_value})
#       {:ok, %User{}}
#       iex> update_user(user, %{field: bad_value})
#       {:error, %Ecto.Changeset{}}
#   """
#   def update_user(%User{} = user,


#   def update_user(%User{} = user,
#     attrs
#   ) do
#     user
#     |> User.changeset(attrs)
#     |> Repo.update()
#   end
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
#   Renders a single user.
#   ## Examples
#       iex> render(UsersWeb.UserJSON, "show.json", %{user: user})
#       %{data: %{id: 1, name: "User1"}}
#   """
#   def show(conn, %{"id" => id}) do
#     user = Accounts.get_user!(id)
#     render(conn, :show, user: user)
#   end
# end
#   @doc """
#   Renders a list of users.
#   ## Examples
#       iex> render(UsersWeb.UserJSON, "index.json", %{users:
#       %{data: [%{id: 1, name: "User1"}, %{id: 2, name: "User2"}]}
#   """
#   def index(conn, _params) do
#     users = Accounts.list_users()
#     render(conn, :index, users: users)
#   end
# end
# end
#   @doc """
#   Fallback controller to handle errors and render appropriate responses.
