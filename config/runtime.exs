import Config

if System.get_env("PHX_SERVER") do
  config :api, ApiWeb.Endpoint, server: true
end

config :api, ApiWeb.Endpoint, http: [port: String.to_integer(System.get_env("PORT", "4000"))]
