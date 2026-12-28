defmodule BananaBankWeb.UsersController do
  use BananaBankWeb, :controller

  alias BananaBank.Users.Create

  def create(connection, params) do
    params
    |> Create.call()
    |> handle_response(connection)
  end

  defp handle_response({:ok, user}, connection) do
    connection
    |> put_status(:created)
    |> render(:create, user: user)
  end

  defp handle_response({:error, changeset}, connection) do
    connection
    |> put_status(:bad_request)
    |> put_view(json: BananaBankWeb.ErrorJSON)
    |> render(:error, changeset: changeset)
  end
end
