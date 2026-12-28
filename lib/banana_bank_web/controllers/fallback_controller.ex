defmodule BananaBankWeb.FallbackController do
  use BananaBankWeb, :controller

  def call(connection, {:error, changeset}) do
    connection
    |> put_status(:bad_request)
    |> put_view(json: BananaBankWeb.ErrorJSON)
    |> render(:error, changeset: changeset)
  end
end
