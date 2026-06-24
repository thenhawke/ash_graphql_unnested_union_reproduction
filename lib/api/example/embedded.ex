defmodule Api.Example.Embedded do
  use Ash.Resource,
    data_layer: :embedded,
    extensions: [AshGraphql.Resource]

  graphql do
    type :embedded
  end

  attributes do
    attribute :title, :string, allow_nil?: false, public?: true
  end
end
