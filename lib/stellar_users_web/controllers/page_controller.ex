# defmodule StellarUsersWeb.PageController do
#   use StellarUsersWeb, :controller

#   def home(conn, _params) do
#     render(conn, :home)
#   end
# end


defmodule StellarUsersWeb.PageController do
  use StellarUsersWeb, :controller

  def index(conn, _params) do
    # Bas simple response, ya HTML render
    html(conn, "<h1>Peace of mind from prototype to production</h1>")
  end
end
#   end
