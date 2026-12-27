defmodule BananaBank.Users.User do
  use Ecto.Schema
  import Ecto.Changeset

  @required_fields [:name, :password_hash, :email, :cep]

  schema "users" do
    field :name, :string
    field :password_hash, :string
    field :email, :string
    field :cep, :string

    timestamps()
  end

  # `user` has a default, so this is both changeset/1 and changeset/2.
  # One argument is `params`; the missing `user` becomes `%__MODULE__{}`.
  # Defaults apply from the left: you can omit `user`, but not `params`.
  def changeset(user \\ %__MODULE__{}, params) do
    user
    |> cast(params, @required_fields)
    # It validates that the name, password_hash, email, and cep are required. So they can't be empty.
    |> validate_required(@required_fields)
    |> validate_length(:name, min: 3)
    |> validate_format(:email, ~r/@/)
    |> validate_length(:cep, is: 8)
  end
end
