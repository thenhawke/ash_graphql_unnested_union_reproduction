import Config

config :ash, policies: [show_policy_breakdowns?: true]

config :api, ApiWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "Pi/U3Lv6+MLxETI1bq4ojS3Ndq14ySllyW3+NO9W6kz1D4bhg+niQHAzpAvsFYkW",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Sort query params output of verified routes for robust url comparisons
config :phoenix,
  sort_verified_routes_query_params: true
