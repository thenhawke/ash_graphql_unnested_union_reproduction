defmodule Api.Example.UnnestedUnion do
  use Ash.Type.NewType,
    subtype_of: :union,
    constraints: [
      types: [
        embedded: [
          type: Api.Example.Embedded
        ],
        typed_struct: [
          type: Api.Example.TypedStruct
        ]
      ]
    ]

  use AshGraphql.Type

  @impl true
  def graphql_type(_), do: :unnested_union

  @impl true
  def graphql_unnested_unions(_constraints), do: [:embedded, :typed_struct]
end
