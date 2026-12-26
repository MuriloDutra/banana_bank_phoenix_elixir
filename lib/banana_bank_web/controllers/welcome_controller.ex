defmodule BananaBankWeb.WelcomeController do
  use BananaBankWeb, :controller

  def index(connection, _params) do
    connection
    |> put_status(:ok)
    |> json(%{message: "Welcome to Banana Bank"})
  end
end
