defmodule ApiWeb.Router do
  use ApiWeb, :router

  pipeline :graphql do
    plug AshGraphql.Plug
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/gql" do
    pipe_through [:graphql]

    forward "/playground", Absinthe.Plug.GraphiQL,
      schema: Module.concat(["ApiWeb.GraphqlSchema"]),
      socket: Module.concat(["ApiWeb.GraphqlSocket"]),
      interface: :simple

    forward "/", Absinthe.Plug, schema: Module.concat(["ApiWeb.GraphqlSchema"])
  end

  scope "/api", ApiWeb do
    pipe_through :api
  end
end
