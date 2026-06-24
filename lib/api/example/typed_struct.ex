defmodule Api.Example.TypedStruct do
  use Ash.TypedStruct

  typed_struct do
    field :title, :string, allow_nil?: false
  end

  use AshGraphql.Type

  @impl true
  def graphql_type(_), do: :typed_struct
end
