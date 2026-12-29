defmodule BananaBank.Users.User do
  use Ecto.Schema
  import Ecto.Changeset

  alias Ecto.Changeset

  @required_fields_create [:name, :password, :email, :cep]
  @required_fields_update [:name, :email, :cep]

  schema "users" do
    field :name, :string

    # virtual means that it's not a database field, it's only in the changeset/logic of the application.
    field :password, :string, virtual: true
    field :password_hash, :string
    field :email, :string
    field :cep, :string

    timestamps()
  end

  # `user` has a default, so this is both changeset/1 and changeset/2.
  # One argument is `params`; the missing `user` becomes `%__MODULE__{}`.
  # Defaults apply from the left: you can omit `user`, but not `params`.
  def changeset(params) do
    # User creation
    %__MODULE__{}
    |> cast(params, @required_fields_create)
    # It validates that the name, password_hash, email, and cep are required. So they can't be empty.
    |> do_validations(@required_fields_create)
    |> add_password_hash()
  end

  def changeset(user, params) do
    # User update
    user
    |> cast(params, @required_fields_create)
    |> do_validations(@required_fields_update)
    |> add_password_hash()
  end

  defp do_validations(changeset, fields) do
    changeset
    |> validate_required(fields)
    |> validate_length(:name, min: 3)
    |> validate_format(:email, ~r/@/)
    |> validate_length(:cep, is: 8)
  end

  defp add_password_hash(%Changeset{valid?: true, changes: %{password: password}} = changeset) do
    change(changeset, %{password_hash: Argon2.hash_pwd_salt(password)})
  end

  # If the changeset is not valid, it returns the changeset as is.
  defp add_password_hash(changeset), do: changeset
end
