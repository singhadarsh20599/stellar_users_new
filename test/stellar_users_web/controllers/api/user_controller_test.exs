defmodule StellarUsersWeb.Api.UserControllerTest do
  use StellarUsersWeb.ConnCase, async: true
  alias StellarUsers.Accounts

  defp unique_email, do:
    "user-" <> Integer.to_string(System.unique_integer([:positive])) <> "@example.com"

  defp valid_attrs do
    # adjust fields to match your schema requirements
    %{name: "TestUser", email: unique_email(), age: 18}
  end

  setup %{conn: conn} do
    {:ok, conn: put_req_header(conn, "accept", "application/json")}
  end

  test "GET /api/users returns 200 and list", %{conn: conn} do
    conn = get(conn, ~p"/api/users")
    assert %{"data" => _list} = json_response(conn, 200)
  end

  test "GET /api/users returns all users", %{conn: conn} do
    {:ok, _user} = Accounts.create_user(valid_attrs())
    conn = get(conn, ~p"/api/users")
    assert %{"data" => data} = json_response(conn, 200)
    assert length(data) >= 1
  end

  test "GET /api/users/:id returns single user", %{conn: conn} do
    {:ok, user} = Accounts.create_user(valid_attrs())
    user_id = user.id

    conn = get(conn, ~p"/api/users/#{user_id}")
    assert %{"data" => %{"id" => id}} = json_response(conn, 200)
    assert id == user_id
  end

  test "POST /api/users creates a new user", %{conn: conn} do
    attrs = valid_attrs()
    conn = post(conn, ~p"/api/users", user: attrs)
    assert %{"data" => %{"name" => name, "email" => email}} = json_response(conn, 201)
    assert name == attrs.name
    assert email == attrs.email
  end
end


