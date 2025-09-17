defmodule StellarUsers.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      StellarUsersWeb.Telemetry,
      StellarUsers.Repo,
      {DNSCluster, query: Application.get_env(:stellar_users, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: StellarUsers.PubSub},
      # Start a worker by calling: StellarUsers.Worker.start_link(arg)
      # {StellarUsers.Worker, arg},
      # Start to serve requests, typically the last entry
      StellarUsersWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: StellarUsers.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    StellarUsersWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
