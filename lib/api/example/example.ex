defmodule Api.Example.Example do
  use Ash.Resource,
    domain: Api.Example,
    extensions: [AshGraphql.Resource]

  graphql do
    type :example
  end

  actions do
    action :single_nested_typed_struct_union, Api.Example.NestedUnion do
      run fn _, _ ->
        {:ok,
         %Ash.Union{
           type: :typed_struct,
           value: %Api.Example.TypedStruct{title: "Hello World"}
         }}
      end
    end

    action :single_nested_embedded_union, Api.Example.NestedUnion do
      run fn _, _ ->
        {:ok,
         %Ash.Union{
           type: :embedded,
           value: %Api.Example.Embedded{title: "Hello World"}
         }}
      end
    end

    action :array_nested_embedded_union, {:array, Api.Example.NestedUnion} do
      run fn _, _ ->
        {:ok,
         [
           %Ash.Union{
             type: :embedded,
             value: %Api.Example.Embedded{title: "Hello World"}
           }
         ]}
      end
    end

    action :array_unnested_embedded_union, {:array, Api.Example.UnnestedUnion} do
      run fn _, _ ->
        {:ok,
         [
           %Ash.Union{
             type: :embedded,
             value: %Api.Example.Embedded{title: "Hello World"}
           }
         ]}
      end
    end

    action :array_nested_typed_struct_union, {:array, Api.Example.NestedUnion} do
      run fn _, _ ->
        {:ok,
         [
           %Ash.Union{
             type: :typed_struct,
             value: %Api.Example.TypedStruct{title: "Hello World"}
           }
         ]}
      end
    end

    action :array_unnested_typed_struct_union, {:array, Api.Example.UnnestedUnion} do
      run fn _, _ ->
        {:ok,
         [
           %Ash.Union{
             type: :typed_struct,
             value: %Api.Example.TypedStruct{title: "Hello World"}
           }
         ]}
      end
    end
  end

  attributes do
    uuid_primary_key :id
  end
end
