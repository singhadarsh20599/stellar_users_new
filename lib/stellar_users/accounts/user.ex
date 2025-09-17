defmodule StellarUsers.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  @derive {Jason.Encoder, only: [:id, :name, :email, :age, :phone, :address, :inserted_at, :updated_at]}
  schema "users" do
    field :name, :string
    field :email, :string
    field :age, :integer
    field :phone, :string
    field :address, :string

    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :email, :age, :phone, :address])
    |> validate_required([:name, :email])
  end
end
