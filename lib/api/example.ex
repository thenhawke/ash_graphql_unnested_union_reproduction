defmodule Api.Example do
  use Ash.Domain,
    otp_app: :api,
    extensions: [AshGraphql.Domain]

  graphql do
    queries do
      action Api.Example.Example, :single_nested_embedded_union, :single_nested_embedded_union

      action Api.Example.Example,
             :single_nested_typed_struct_union,
             :single_nested_typed_struct_union

      action Api.Example.Example, :array_nested_embedded_union, :array_nested_embedded_union

      action Api.Example.Example, :array_unnested_embedded_union, :array_unnested_embedded_union

      action Api.Example.Example,
             :array_nested_typed_struct_union,
             :array_nested_typed_struct_union

      action Api.Example.Example,
             :array_unnested_typed_struct_union,
             :array_unnested_typed_struct_union
    end
  end

  resources do
    resource Api.Example.Example
  end
end
