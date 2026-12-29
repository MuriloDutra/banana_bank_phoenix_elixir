defmodule BananaBankWeb.UsersController do
  use BananaBankWeb, :controller

  alias BananaBank.Users
  alias Users.User

  action_fallback BananaBankWeb.FallbackController

  def create(connection, params) do
    with {:ok, %User{} = user} <- Users.create(params) do
      connection
      |> put_status(:created)
      |> render(:create, user: user)
    end
  end
end
