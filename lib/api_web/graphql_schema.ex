defmodule ApiWeb.GraphqlSchema do
  use Absinthe.Schema

  use AshGraphql,
    domains: [Api.Example]

  import_types Absinthe.Plug.Types

  query do
  end

  mutation do
  end

  subscription do
  end
end
