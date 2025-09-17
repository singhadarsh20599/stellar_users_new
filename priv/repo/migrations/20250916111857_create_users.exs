defmodule StellarUsers.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :name, :string
      add :email, :string
      add :age, :integer
      add :phone, :string
      add :address, :text

      timestamps(type: :utc_datetime)
    end
  end
end
