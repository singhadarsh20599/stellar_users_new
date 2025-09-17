defmodule StellarUsers.Repo do
  use Ecto.Repo,
    otp_app: :stellar_users,
    adapter: Ecto.Adapters.Postgres
end
