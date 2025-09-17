# defmodule StellarUsersWeb.Router do
#   use StellarUsersWeb, :router

#   pipeline :api do
#     plug :accepts, ["json"]
#   end

#   scope "/api", StellarUsersWeb.API, as: :api do
#     pipe_through :api

#     resources "/users", UserController, except: [:new, :edit]
#   end
# end



# # defmodule StellarUsersWeb.Router do
# #   use StellarUsersWeb, :router

# #   pipeline :browser do
# #     plug :accepts, ["html"]
# #     plug :fetch_session
# #     plug :fetch_live_flash
# #     plug :put_root_layout, html: {StellarUsersWeb.Layouts, :root}
# #     plug :protect_from_forgery
# #     plug :put_secure_browser_headers
# #   end

# #   pipeline :api do
# #     plug :accepts, ["json"]
# #   end

# #   scope "/", StellarUsersWeb do
# #   pipe_through :api
# #   # alias StellarUsersWeb.UserController

# #   # Homepage will be users list
# #   get "/", UserController, :index
# #   resources "/users", UserController
# # end

# # scope "/api", StellarUsersWeb.API, as: :api do
# #   pipe_through :api

# #   # JSON API routes (index/show/create/update/delete)
# #   resources "/users", UserController, except: [:new, :edit]
# # end

#   # Other scopes may use custom stacks.
#   # scope "/api", StellarUsersWeb do
#   #   pipe_through :api
#   # end

#   # Enable LiveDashboard and Swoosh mailbox preview in development
#   if Application.compile_env(:stellar_users, :dev_routes) do
#     # If you want to use the LiveDashboard in production, you should put
#     # it behind authentication and allow only admins to access it.
#     # If your application does not have an admins-only section yet,
#     # you can use Plug.BasicAuth to set up some basic authentication
#     # as long as you are also using SSL (which you should anyway).
#     import Phoenix.LiveDashboard.Router

#     scope "/dev" do
#       pipe_through :browser

#       live_dashboard "/dashboard", metrics: StellarUsersWeb.Telemetry
#       forward "/mailbox", Plug.Swoosh.MailboxPreview
#     end
#   end
# end


defmodule StellarUsersWeb.Router do
  use StellarUsersWeb, :router

  # Browser pipeline for HTML requests
  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {StellarUsersWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  # API pipeline for JSON requests
  pipeline :api do
    plug :accepts, ["json"]
  end

  # Browser routes (HTML) - User CRUD
  scope "/", StellarUsersWeb do
  pipe_through :browser

  get "/", PageController, :index  # ye root "/" ke liye
  resources "/users", UserController
end

  # API routes (JSON) - Users
  scope "/api", StellarUsersWeb.Api, as: :api do
    pipe_through :api

    resources "/users", UserController, except: [:new, :edit]
  end

  # Dev-only dashboard & mailbox preview
  if Application.compile_env(:stellar_users, :dev_routes) do
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: StellarUsersWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
