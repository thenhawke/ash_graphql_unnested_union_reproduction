defmodule Api.Example.NestedUnion do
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
  def graphql_type(_), do: :nested_union
end
