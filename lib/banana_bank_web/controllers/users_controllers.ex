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

  def show(connection, %{"id" => id}) do
    with {:ok, %User{} = user} <- Users.get(id) do
      connection
      |> put_status(:ok)
      |> render(:get, user: user)
    end
  end

  def update(connection, params) do
    with {:ok, %User{} = user} <- Users.update(params) do
      connection
      |> put_status(:ok)
      |> render(:update, user: user)
    end
  end

  def delete(connection, %{"id" => id}) do
    with {:ok, %User{} = user} <- Users.delete(id) do
      connection
      |> put_status(:ok)
      |> render(:delete, user: user)
    end
  end
end
